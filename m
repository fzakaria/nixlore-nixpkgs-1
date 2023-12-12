From: "Noah Santschi-Cooney" <noah@santschi-cooney.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openrazer: add additional battery notifier options
Date: Tue, 12 Dec 2023 13:45:23 +0000
Message-ID: <273761.patch.c848338f841a@nixpkgs.nixlore.dev>
In-Reply-To: <273761@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761/commits/c848338f841aa95d70d796ade06bd7c11f1c83e1
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/openrazer.nix | 40 +++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index 99b551054323..8a2aec1bd419 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -19,7 +19,9 @@ let
       [Startup]
       sync_effects_enabled = ${toPyBoolStr cfg.syncEffectsEnabled}
       devices_off_on_screensaver = ${toPyBoolStr cfg.devicesOffOnScreensaver}
-      mouse_battery_notifier = ${toPyBoolStr cfg.mouseBatteryNotifier}
+      battery_notifier = ${toPyBoolStr cfg.mouseBatteryNotifier}
+      battery_notifier_freq = ${builtins.toString cfg.mouseBatteryNotifierFrequency}
+      battery_notifier_percent = ${builtins.toString cfg.mouseBatteryNotifierPercentage}
 
       [Statistics]
       key_statistics = ${toPyBoolStr cfg.keyStatistics}
@@ -86,6 +88,24 @@ in
         '';
       };
 
+      mouseBatteryNotifierFrequency = mkOption {
+        type = types.int;
+        default = 600;
+        description = lib.mdDoc ''
+          How often battery notifications should be shown (in seconds).
+          A value of 0 disables notifications.
+        '';
+      };
+
+      mouseBatteryNotifierPercentage = mkOption {
+        type = types.int;
+        default = 33;
+        description = lib.mdDoc ''
+          At what battery percentage the device should reach before
+          sending notifications.
+        '';
+      };
+
       keyStatistics = mkOption {
         type = types.bool;
         default = false;
@@ -127,15 +147,15 @@ in
     systemd.user.services.openrazer-daemon = {
       description = "Daemon to manage razer devices in userspace";
       unitConfig.Documentation = "man:openrazer-daemon(8)";
-        # Requires a graphical session so the daemon knows when the screensaver
-        # starts. See the 'devicesOffOnScreensaver' option.
-        wantedBy = [ "graphical-session.target" ];
-        partOf = [ "graphical-session.target" ];
-        serviceConfig = {
-          Type = "dbus";
-          BusName = "org.razer";
-          ExecStart = "${daemonExe} --foreground";
-          Restart = "always";
+      # Requires a graphical session so the daemon knows when the screensaver
+      # starts. See the 'devicesOffOnScreensaver' option.
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.razer";
+        ExecStart = "${daemonExe} --foreground";
+        Restart = "always";
       };
     };
   };
