From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tuxedo-keyboard: rename module to tuxedo-drivers
Date: Sun, 03 Mar 2024 13:56:16 +0000
Message-ID: <293017.patch.6c9d023f984a@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017/commits/6c9d023f984a8dc4be87ea7752ef700f09daf1f6
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tuxedo-drivers.nix  | 45 ++++++++++++++++++++++
 nixos/modules/hardware/tuxedo-keyboard.nix | 35 -----------------
 nixos/modules/module-list.nix              |  2 +-
 3 files changed, 46 insertions(+), 36 deletions(-)
 create mode 100644 nixos/modules/hardware/tuxedo-drivers.nix
 delete mode 100644 nixos/modules/hardware/tuxedo-keyboard.nix

diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
new file mode 100644
index 000000000000..a2532bff36ec
--- /dev/null
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -0,0 +1,45 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.tuxedo-drivers;
+  tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
+in
+  {
+    imports = [
+      (mkRenamedOptionModule [ "hardware" "tuxedo-keyboard" "enable" ] [ "hardware" "tuxedo-drivers" "enable" ])
+    ];
+    options.hardware.tuxedo-drivers = {
+      enable = mkEnableOption ''
+          Driver pack for tuxedo devices including
+          - Driver for Fn-keys
+          - SysFS control of brightness/color/mode for most TUXEDO keyboards
+          - Hardware I/O driver for TUXEDO Control Center
+
+          To configure the driver, pass the options to the {option}`boot.kernelParams` configuration.
+          There are several parameters you can change. It's best to check at the source code description which options are supported.
+          You can find all the supported parameters at: <https://github.com/tuxedocomputers/tuxedo-keyboard#kernelparam>
+
+          In order to use the `custom` lighting with the maximumg brightness and a color of `0xff0a0a` one would put pass {option}`boot.kernelParams` like this:
+
+          ```
+          boot.kernelParams = [
+           "tuxedo_keyboard.mode=0"
+           "tuxedo_keyboard.brightness=255"
+           "tuxedo_keyboard.color_left=0xff0a0a"
+          ];
+          ```
+      '';
+    };
+
+    config = mkIf cfg.enable
+    {
+      boot.kernelModules = [
+        "tuxedo_keyboard"
+        "tuxedo_compatibility_check"
+        "tuxedo_io"
+      ];
+      boot.extraModulePackages = [ tuxedo-drivers ];
+    };
+  }
diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
deleted file mode 100644
index f90dfc6e3134..000000000000
--- a/nixos/modules/hardware/tuxedo-keyboard.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.hardware.tuxedo-keyboard;
-  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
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
-      boot.extraModulePackages = [ tuxedo-keyboard ];
-    };
-  }
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0ea9b57336bc..02a0f87495f1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -98,7 +98,7 @@
   ./hardware/sensor/iio.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
-  ./hardware/tuxedo-keyboard.nix
+  ./hardware/tuxedo-drivers.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
   ./hardware/uni-sync.nix
