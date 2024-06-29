From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add armTrustedFirmwareJ784S4
Date: Sat, 29 Jun 2024 04:43:31 +0000
Message-ID: <323306.patch.1ef0020f1486@nixpkgs.nixlore.dev>
In-Reply-To: <323306@nixpkgs.nixlore.dev>
References: <323306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323306/commits/1ef0020f1486f734abbb6a47b553b65d53c23473
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 7 +++++++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 8 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 28fffb24bcf3..aee423077a83 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -125,6 +125,13 @@ in {
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["build/${platform}/release/bl31.bin"];
   };
+  
+  armTrustedFirmwareJ784S4 = buildArmTrustedFirmware rec {
+    extraMakeFlags = ["bl31" "TARGET_BOARD=j784s4" "K3_USART=0x8"];
+    platform = "k3";
+    extraMeta.platforms = ["aarch64-linux"];
+    filesToInstall = [ "build/${platform}/j784s4/release/bl31.bin"];
+  };
 
   armTrustedFirmwareQemu = buildArmTrustedFirmware rec {
     platform = "qemu";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28f987a534bc..1cdce3b7e972 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26651,6 +26651,7 @@ with pkgs;
     armTrustedFirmwareAllwinner
     armTrustedFirmwareAllwinnerH616
     armTrustedFirmwareAllwinnerH6
+    armTrustedFirmwareJ784S4
     armTrustedFirmwareQemu
     armTrustedFirmwareRK3328
     armTrustedFirmwareRK3399
