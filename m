From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tuxedo-drivers: rename from tuxedo-keyboard
Date: Sun, 02 Jun 2024 17:40:18 +0000
Message-ID: <316708.patch.b8ef83fc0c4a@nixpkgs.nixlore.dev>
In-Reply-To: <316708@nixpkgs.nixlore.dev>
References: <316708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316708/commits/b8ef83fc0c4ac28abb54a800eda03d17a36e4d9b
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tuxedo-drivers.nix     | 23 ++++++++++++
 nixos/modules/hardware/tuxedo-keyboard.nix    | 35 -------------------
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/services/hardware/tuxedo-rs.nix |  2 +-
 .../linux/tuxedo-drivers/default.nix          |  2 +-
 5 files changed, 26 insertions(+), 38 deletions(-)
 create mode 100644 nixos/modules/hardware/tuxedo-drivers.nix
 delete mode 100644 nixos/modules/hardware/tuxedo-keyboard.nix

diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
new file mode 100644
index 000000000000..a2ab60be72f7
--- /dev/null
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -0,0 +1,23 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.tuxedo-drivers;
+  tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
+in
+  {
+    imports = [
+      (mkRenamedOptionModule ["hardware" "tuxedo-keyboard" ] ["hardware" "tuxedo-drivers" ])
+    ];
+
+    options.hardware.tuxedo-drivers = {
+      enable = mkEnableOption "the drivers for TUXEDO Computers laptops.";
+    };
+
+    config = mkIf cfg.enable
+    {
+      boot.kernelModules = ["tuxedo_keyboard"];
+      boot.extraModulePackages = [ tuxedo-drivers ];
+    };
+  }
diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
deleted file mode 100644
index 76dd645fbf5b..000000000000
--- a/nixos/modules/hardware/tuxedo-keyboard.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.tuxedo-keyboard;
-  tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
-in
-  {
-    options.hardware.tuxedo-keyboard = {
-      enable = mkEnableOption ''
-          the tuxedo-keyboard driver.
-
-          To configure the driver, pass the options to the {option}`boot.kernelParams` configuration.
-          There are several parameters you can change. It's best to check at the source code description which options are supported.
-          You can find all the supported parameters at: <https://github.com/tuxedocomputers/tuxedo-keyboard#kernelparam>
-
-          In order to use the `custom` lighting with the maximumg brightness and a color of `0xff0a0a` one would put pass {option}`boot.kernelParams` like this:
-
-          ```
-          boot.kernelParams = [
-           "tuxedo_keyboard.mode=0"
-           "tuxedo_keyboard.brightness=255"
-           "tuxedo_keyboard.color_left=0xff0a0a"
-          ];
-          ```
-      '';
-    };
-
-    config = mkIf cfg.enable
-    {
-      boot.kernelModules = ["tuxedo_keyboard"];
-      boot.extraModulePackages = [ tuxedo-drivers ];
-    };
-  }
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 159696be8b6d..ab23b419c57e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -97,7 +97,7 @@
   ./hardware/sensor/iio.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
-  ./hardware/tuxedo-keyboard.nix
+  ./hardware/tuxedo-drivers.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
   ./hardware/uni-sync.nix
diff --git a/nixos/modules/services/hardware/tuxedo-rs.nix b/nixos/modules/services/hardware/tuxedo-rs.nix
index 506454c1cadf..25ebfc181dc0 100644
--- a/nixos/modules/services/hardware/tuxedo-rs.nix
+++ b/nixos/modules/services/hardware/tuxedo-rs.nix
@@ -17,7 +17,7 @@ in
 
   config = mkIf cfg.enable (mkMerge [
     {
-      hardware.tuxedo-keyboard.enable = true;
+      hardware.tuxedo-drivers.enable = true;
 
       systemd = {
         services.tailord = {
diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index 32ae09513912..1bb8d85316e0 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       This driver provides support for Fn keys, brightness/color/mode for most TUXEDO
       keyboards (except white backlight-only models).
 
-      Can be used with the "hardware.tuxedo-keyboard" NixOS module.
+      Can be used with the "hardware.tuxedo-drivers" NixOS module.
     '';
     maintainers = [ lib.maintainers.blanky0230 ];
     platforms = lib.platforms.linux;
