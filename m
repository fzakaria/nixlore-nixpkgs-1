From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tuxedo-keyboard: rename module to tuxedo-drivers
Date: Sat, 21 Sep 2024 11:51:08 +0000
Message-ID: <343483.patch.29586e1a49db@nixpkgs.nixlore.dev>
In-Reply-To: <343483@nixpkgs.nixlore.dev>
References: <343483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343483/commits/29586e1a49dba3affa70e08d2edc0fcef70d2663
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tuxedo-drivers.nix  | 42 ++++++++++++++++++++++
 nixos/modules/hardware/tuxedo-keyboard.nix | 32 -----------------
 nixos/modules/module-list.nix              |  2 +-
 3 files changed, 43 insertions(+), 33 deletions(-)
 create mode 100644 nixos/modules/hardware/tuxedo-drivers.nix
 delete mode 100644 nixos/modules/hardware/tuxedo-keyboard.nix

diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
new file mode 100644
index 000000000000..70cf00f2f3e0
--- /dev/null
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -0,0 +1,42 @@
+{ config, lib, pkgs, ... }:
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
+    config = lib.mkIf cfg.enable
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
index 01ec486fb88f..000000000000
--- a/nixos/modules/hardware/tuxedo-keyboard.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ config, lib, pkgs, ... }:
-let
-  cfg = config.hardware.tuxedo-keyboard;
-  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
-in
-  {
-    options.hardware.tuxedo-keyboard = {
-      enable = lib.mkEnableOption ''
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
-    config = lib.mkIf cfg.enable
-    {
-      boot.kernelModules = ["tuxedo_keyboard"];
-      boot.extraModulePackages = [ tuxedo-keyboard ];
-    };
-  }
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 97ea85cfb89a..eadba58e8c12 100644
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
