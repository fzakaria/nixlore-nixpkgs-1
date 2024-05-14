From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: build failure with older versions
Date: Tue, 14 May 2024 09:46:42 +0000
Message-ID: <311614.patch.ffb92fa96558@nixpkgs.nixlore.dev>
In-Reply-To: <311614@nixpkgs.nixlore.dev>
References: <311614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311614/commits/ffb92fa9655865b6850db61de8f1a236010e5b83
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix for build failure with version older than v2023.07

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 pkgs/misc/uboot/default.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 837070e65614..050f96c9f55f 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -62,9 +62,7 @@ let
 
     src = if src == null then defaultSrc else src;
 
-    patches = [
-      ./0001-configs-rpi-allow-for-bigger-kernels.patch
-    ] ++ extraPatches;
+    patches = extraPatches;
 
     postPatch = ''
       ${lib.concatMapStrings (script: ''
@@ -492,42 +490,63 @@ in {
   };
 
   ubootRaspberryPi = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_defconfig";
     extraMeta.platforms = ["armv6l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi2 = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_2_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi3_32bit = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_3_32b_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi3_64bit = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_3_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi4_32bit = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_4_32b_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPi4_64bit = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_4_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
   ubootRaspberryPiZero = buildUBoot {
+    extraPatches = [
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+    ];
     defconfig = "rpi_0_w_defconfig";
     extraMeta.platforms = ["armv6l-linux"];
     filesToInstall = ["u-boot.bin"];
