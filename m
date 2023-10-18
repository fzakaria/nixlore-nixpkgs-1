From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 15:18:57 +0000
Message-ID: <261857.patch.e23bd220600a@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857/commits/e23bd220600a97c4225d0e06f778c3ec41d4d3fa
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This converts `sdImage.populateFirmwareCommands` into a
derivation that can be used to obtain firmware partition contents.

For example for `sd-image-armv7l-multiplatform`,
given a `test_firmware.nix` file containing

```
{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix>
  ];
  nixpkgs = {
    crossSystem.system = "armv7l-linux";
    overlays = [
    ];
  };
}
```

we can now do

```
nix-build '<nixpkgs/nixos>' \
  -A config.sdImage.firmwarePartitionContents \
  -I nixos-config=./test_firmware.nix
```
---
 .../installer/sd-card/sd-image-aarch64.nix    | 118 ++++++++++--------
 .../sd-card/sd-image-armv7l-multiplatform.nix |  13 +-
 .../sd-card/sd-image-powerpc64le.nix          |   1 -
 .../sd-card/sd-image-raspberrypi.nix          |  13 +-
 .../sd-card/sd-image-riscv64-qemu.nix         |   1 -
 .../installer/sd-card/sd-image-x86_64.nix     |   1 -
 nixos/modules/installer/sd-card/sd-image.nix  |  45 +++++--
 7 files changed, 116 insertions(+), 76 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index 20949b394f7d..5a77eda369fc 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -1,6 +1,11 @@
 # To build, use:
 # nix-build nixos -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix -A config.system.build.sdImage
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 {
   imports = [
@@ -16,56 +21,63 @@
   # The serial ports listed here are:
   # - ttyS0: for Tegra (Jetson TX1)
   # - ttyAMA0: for QEMU's -machine virt
-  boot.kernelParams = ["console=ttyS0,115200n8" "console=ttyAMA0,115200n8" "console=tty0"];
+  boot.kernelParams = [
+    "console=ttyS0,115200n8"
+    "console=ttyAMA0,115200n8"
+    "console=tty0"
+  ];
 
   sdImage = {
-    populateFirmwareCommands = let
-      configTxt = pkgs.writeText "config.txt" ''
-        [pi3]
-        kernel=u-boot-rpi3.bin
-
-        # Otherwise the serial output will be garbled.
-        core_freq=250
-
-        [pi02]
-        kernel=u-boot-rpi3.bin
-
-        [pi4]
-        kernel=u-boot-rpi4.bin
-        enable_gic=1
-        armstub=armstub8-gic.bin
-
-        # Otherwise the resolution will be weird in most cases, compared to
-        # what the pi3 firmware does by default.
-        disable_overscan=1
-
-        # Supported in newer board revisions
-        arm_boost=1
-
-        [cm4]
-        # Enable host mode on the 2711 built-in XHCI USB controller.
-        # This line should be removed if the legacy DWC2 controller is required
-        # (e.g. for USB device mode) or if USB support is not required.
-        otg_mode=1
-
-        [all]
-        # Boot in 64-bit mode.
-        arm_64bit=1
-
-        # U-Boot needs this to work, regardless of whether UART is actually used or not.
-        # Look in arch/arm/mach-bcm283x/Kconfig in the U-Boot tree to see if this is still
-        # a requirement in the future.
-        enable_uart=1
-
-        # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
-        # when attempting to show low-voltage or overtemperature warnings.
-        avoid_warnings=1
-      '';
-      in ''
-        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
+    firmwarePartitionContents =
+      let
+        configTxt = pkgs.writeText "config.txt" ''
+          [pi3]
+          kernel=u-boot-rpi3.bin
+
+          # Otherwise the serial output will be garbled.
+          core_freq=250
+
+          [pi02]
+          kernel=u-boot-rpi3.bin
+
+          [pi4]
+          kernel=u-boot-rpi4.bin
+          enable_gic=1
+          armstub=armstub8-gic.bin
+
+          # Otherwise the resolution will be weird in most cases, compared to
+          # what the pi3 firmware does by default.
+          disable_overscan=1
+
+          # Supported in newer board revisions
+          arm_boost=1
+
+          [cm4]
+          # Enable host mode on the 2711 built-in XHCI USB controller.
+          # This line should be removed if the legacy DWC2 controller is required
+          # (e.g. for USB device mode) or if USB support is not required.
+          otg_mode=1
+
+          [all]
+          # Boot in 64-bit mode.
+          arm_64bit=1
+
+          # U-Boot needs this to work, regardless of whether UART is actually used or not.
+          # Look in arch/arm/mach-bcm283x/Kconfig in the U-Boot tree to see if this is still
+          # a requirement in the future.
+          enable_uart=1
+
+          # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
+          # when attempting to show low-voltage or overtemperature warnings.
+          avoid_warnings=1
+        '';
+      in
+      pkgs.runCommand "firmwarePartitionContents" { } ''
+        mkdir $out
+        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $out)
 
         # Add the config
-        cp ${configTxt} firmware/config.txt
+        cp ${configTxt} $out/config.txt
 
         # Add pi3 specific files
         cp ${pkgs.ubootRaspberryPi3_64bit}/u-boot.bin firmware/u-boot-rpi3.bin
@@ -77,12 +89,12 @@
         cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2710-rpi-zero-2-w.dtb firmware/
 
         # Add pi4 specific files
-        cp ${pkgs.ubootRaspberryPi4_64bit}/u-boot.bin firmware/u-boot-rpi4.bin
-        cp ${pkgs.raspberrypi-armstubs}/armstub8-gic.bin firmware/armstub8-gic.bin
-        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-4-b.dtb firmware/
-        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-400.dtb firmware/
-        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4.dtb firmware/
-        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4s.dtb firmware/
+        cp ${pkgs.ubootRaspberryPi4_64bit}/u-boot.bin $out/u-boot-rpi4.bin
+        cp ${pkgs.raspberrypi-armstubs}/armstub8-gic.bin $out/armstub8-gic.bin
+        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-4-b.dtb $out
+        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-400.dtb $out
+        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4.dtb $out
+        cp ${pkgs.raspberrypifw}/share/raspberrypi/boot/bcm2711-rpi-cm4s.dtb $out
       '';
     populateRootCommands = ''
       mkdir -p ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
index 1fa88ad280ef..35ce973792a2 100644
--- a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
@@ -34,7 +34,7 @@
   ];
 
   sdImage = {
-    populateFirmwareCommands =
+    firmwarePartitionContents =
       let
         configTxt = pkgs.writeText "config.txt" ''
           # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
@@ -52,11 +52,12 @@
           enable_uart=1
         '';
       in
-      ''
-        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
-        cp ${pkgs.ubootRaspberryPi2}/u-boot.bin firmware/u-boot-rpi2.bin
-        cp ${pkgs.ubootRaspberryPi3_32bit}/u-boot.bin firmware/u-boot-rpi3.bin
-        cp ${configTxt} firmware/config.txt
+      pkgs.runCommand "firmwarePartitionContents" { } ''
+        mkdir $out
+        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $out)
+        cp ${pkgs.ubootRaspberryPi2}/u-boot.bin $out/u-boot-rpi2.bin
+        cp ${pkgs.ubootRaspberryPi3_32bit}/u-boot.bin $out/u-boot-rpi3.bin
+        cp ${configTxt} $out/config.txt
       '';
     populateRootCommands = ''
       mkdir -p ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix b/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
index 549bd21f6b08..28e5045c15fb 100644
--- a/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
+++ b/nixos/modules/installer/sd-card/sd-image-powerpc64le.nix
@@ -29,7 +29,6 @@
   boot.kernelParams = [ "console=hvc0" ];
 
   sdImage = {
-    populateFirmwareCommands = "";
     populateRootCommands =
       ''
         mkdir -p ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
index dcb3fcf79ba7..5ba432fb4bef 100644
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
+++ b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
@@ -20,7 +20,7 @@
   boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi1;
 
   sdImage = {
-    populateFirmwareCommands =
+    firmwarePartitionContents =
       let
         configTxt = pkgs.writeText "config.txt" ''
           # u-boot refuses to start (gets stuck at rainbow polygon) without this,
@@ -38,11 +38,12 @@
           kernel=u-boot-rpi1.bin
         '';
       in
-      ''
-        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf *.dtb $NIX_BUILD_TOP/firmware/)
-        cp ${pkgs.ubootRaspberryPiZero}/u-boot.bin firmware/u-boot-rpi0.bin
-        cp ${pkgs.ubootRaspberryPi}/u-boot.bin firmware/u-boot-rpi1.bin
-        cp ${configTxt} firmware/config.txt
+      pkgs.runCommand "firmwarePartitionContents" { } ''
+        mkdir $out
+        (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $out)
+        cp ${pkgs.ubootRaspberryPiZero}/u-boot.bin $out/u-boot-rpi0.bin
+        cp ${pkgs.ubootRaspberryPi}/u-boot.bin $out/u-boot-rpi1.bin
+        cp ${configTxt} $out/config.txt
       '';
     populateRootCommands = ''
       mkdir -p ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
index e4bfa7591b62..c001ad7c75fc 100644
--- a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
@@ -31,7 +31,6 @@
   ];
 
   sdImage = {
-    populateFirmwareCommands = "";
     populateRootCommands = ''
       mkdir -p ./files/boot
       ${config.boot.loader.generic-extlinux-compatible.populateCmd} -c ${config.system.build.toplevel} -d ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image-x86_64.nix b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
index 731ab0fa88a4..91d4e279cd10 100644
--- a/nixos/modules/installer/sd-card/sd-image-x86_64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-x86_64.nix
@@ -23,7 +23,6 @@
   boot.consoleLogLevel = lib.mkDefault 7;
 
   sdImage = {
-    populateFirmwareCommands = "";
     populateRootCommands = ''
       mkdir -p ./files/boot
       ${config.boot.loader.generic-extlinux-compatible.populateCmd} -c ${config.system.build.toplevel} -d ./files/boot
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 617f10edddf6..3f44fa1722d3 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -51,6 +51,22 @@ in
         "fileName"
       ];
     })
+    (mkRemovedOptionModule [ "sdImage" "populateFirmwareCommands" ] ''
+      Use sdImage.firmwarePartitionContents instead.
+
+      For example, if your sdImage.populateFirmwareCommands were:
+
+        '''
+          cp ''${pkgs.myBootLoader}/u-boot.bin firmware/
+        '''
+
+      You need to convert it to a derivation creating a directory:
+
+        pkgs.runCommand "myFirmware" {} '''
+          mkdir $out
+          cp ''${pkgs.myBootLoader}/u-boot.bin $out/
+        '''
+    '')
     ../../profiles/all-hardware.nix
     ../../image/file-options.nix
   ];
@@ -115,12 +131,17 @@ in
       '';
     };
 
-    populateFirmwareCommands = mkOption {
-      example = literalExpression "'' cp \${pkgs.myBootLoader}/u-boot.bin firmware/ ''";
+    firmwarePartitionContents = mkOption {
+      type = types.nullOr types.path;
+      default = null;
       description = ''
-        Shell commands to populate the ./firmware directory.
-        All files in that directory are copied to the
-        /boot/firmware partition on the SD image.
+        Directory representing /boot/firmware partition on the SD image.
+      '';
+      example = literalExpression ''
+        pkgs.runCommand "myFirmware" {} '''
+          mkdir $out
+          cp ''${pkgs.myBootLoader}/u-boot.bin $out/
+        '''
       '';
     };
 
@@ -251,9 +272,17 @@ in
 
         mkfs.vfat --invariant -i ${config.sdImage.firmwarePartitionID} -n ${config.sdImage.firmwarePartitionName} firmware_part.img
 
-        # Populate the files intended for /boot/firmware
-        mkdir firmware
-        ${config.sdImage.populateFirmwareCommands}
+        ${if (!isNull config.sdImage.firmwarePartitionContents)
+          then
+          ''
+          # Copy the files intended for /boot/firmware
+          test -d ${config.sdImage.firmwarePartitionContents} \
+              || (echo "Output of sdImage.firmwarePartitionContents is not a directory"; exit 1)
+          cp -rv ${config.sdImage.firmwarePartitionContents} firmware
+          ''
+          else
+          "mkdir firmware"
+        }
 
         find firmware -exec touch --date=2000-01-01 {} +
         # Copy the populated /boot/firmware into the SD image
