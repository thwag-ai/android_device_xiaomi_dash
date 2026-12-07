#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
# Lab builds (userdebug) must be debuggable so adb root works on the device.
# vendor/lineage/config/common.mk sets PRODUCT_NOT_DEBUGGABLE_IN_USERDEBUG := true
# for every non-eng build unless WITH_ADB_INSECURE is defined. Use that switch
# instead of fighting the single-value product var, and scope it to userdebug so
# the release (user) build keeps adb authentication and ro.debuggable=0.
ifneq ($(filter userdebug,$(TARGET_BUILD_VARIANT)),)
WITH_ADB_INSECURE := true
endif

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from dash device
$(call inherit-product, device/xiaomi/dash/device.mk)

# Google apps: die GMS-Variante bringt die Pixel-GMS-Blobs mit (vendor/pixel/gms,
# vererbt in vendor/lineage/config/common.mk). MindTheGapps definiert dieselben
# Module (Phonesky, GoogleServicesFramework, MarkupGoogle_v2) -> Namespace-Konflikt.
# Deshalb nur fuer die VANILLA-Variante erben.
ifneq ($(WITH_GMS),true)
$(call inherit-product, vendor/gapps/arm64/arm64-vendor.mk)
endif

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := dash
PRODUCT_NAME := lineage_dash
PRODUCT_BRAND := POCO
PRODUCT_MODEL := 2602BPC18G
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_BRAND_FOR_ATTESTATION := $(PRODUCT_BRAND)
PRODUCT_DEVICE_FOR_ATTESTATION := $(PRODUCT_DEVICE)
PRODUCT_MODEL_FOR_ATTESTATION := $(PRODUCT_MODEL)
PRODUCT_NAME_FOR_ATTESTATION := dash_global
PRODUCT_MANUFACTURER_FOR_ATTESTATION := $(PRODUCT_MANUFACTURER)

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# MIUI-Cam ist die einzige Kamera-App. Aperture kommt aus
# vendor/lineage/config/common_mobile_full.mk und wird hier wieder entfernt.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 16 BP2A.250605.031.A3 16OS3.1.260610.093029543.MTPEGL.S release-keys" \
    BuildFingerprint=POCO/dash_global/dash:16/BP2A.250605.031.A3/OS3.0.302.0.WPLMIXM:user/release-keys \
    DeviceName=dash \
    DeviceProduct=dash_global \
    SystemDevice=dash \
    SystemName=dash_global
PRODUCT_PACKAGES := $(filter-out Aperture,$(PRODUCT_PACKAGES))
