From: "Noah Santschi-Cooney" <noah@santschi-cooney.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] move battery notifier to config submodule
Date: Tue, 12 Dec 2023 13:45:24 +0000
Message-ID: <273761.patch.f0e43a92ac3f@nixpkgs.nixlore.dev>
In-Reply-To: <273761@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761/commits/f0e43a92ac3fc4e7bab91c6175a6f5b86aa64781
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/openrazer.nix | 58 ++++++++++++++++++++--------
 1 file changed, 41 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index 8a2aec1bd419..c2198b2e666e 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -19,9 +19,9 @@ let
       [Startup]
       sync_effects_enabled = ${toPyBoolStr cfg.syncEffectsEnabled}
       devices_off_on_screensaver = ${toPyBoolStr cfg.devicesOffOnScreensaver}
-      battery_notifier = ${toPyBoolStr cfg.mouseBatteryNotifier}
-      battery_notifier_freq = ${builtins.toString cfg.mouseBatteryNotifierFrequency}
-      battery_notifier_percent = ${builtins.toString cfg.mouseBatteryNotifierPercentage}
+      battery_notifier = ${toPyBoolStr (cfg.mouseBatteryNotifier || cfg.batteryNotifier.enable)}
+      battery_notifier_freq = ${builtins.toString cfg.batteryNotifier.frequency}
+      battery_notifier_percent = ${builtins.toString cfg.batteryNotifier.percentage}
 
       [Statistics]
       key_statistics = ${toPyBoolStr cfg.keyStatistics}
@@ -88,22 +88,39 @@ in
         '';
       };
 
-      mouseBatteryNotifierFrequency = mkOption {
-        type = types.int;
-        default = 600;
+      batteryNotifier = mkOption {
         description = lib.mdDoc ''
-          How often battery notifications should be shown (in seconds).
-          A value of 0 disables notifications.
-        '';
-      };
-
-      mouseBatteryNotifierPercentage = mkOption {
-        type = types.int;
-        default = 33;
-        description = lib.mdDoc ''
-          At what battery percentage the device should reach before
-          sending notifications.
+          Settings for device battery notifications.
         '';
+        default = {};
+        type = types.submodule {
+          options = {
+            enable = mkOption {
+              type = types.bool;
+              default = true;
+              description = lib.mdDoc ''
+                Mouse battery notifier.
+              '';
+            };
+            frequency = mkOption {
+              type = types.int;
+              default = 600;
+              description = lib.mdDoc ''
+                How often battery notifications should be shown (in seconds).
+                A value of 0 disables notifications.
+              '';
+            };
+
+            percentage = mkOption {
+              type = types.int;
+              default = 33;
+              description = lib.mdDoc ''
+                At what battery percentage the device should reach before
+                sending notifications.
+              '';
+            };
+          };
+        };
       };
 
       keyStatistics = mkOption {
@@ -127,6 +144,13 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings = flatten [
+      (optional cfg.mouseBatteryNotifier ''
+        The option openrazer.mouseBatteryNotifier is deprecated.
+        Please use openrazer.batteryNotifier instead to enable and configure battery notifications.
+      '')
+    ];
+
     boot.extraModulePackages = [ kernelPackages.openrazer ];
     boot.kernelModules = drivers;
 
