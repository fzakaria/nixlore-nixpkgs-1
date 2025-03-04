From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/hddfancontrol: support v2 argument format
Date: Tue, 04 Mar 2025 15:02:17 +0000
Message-ID: <387029.patch.6a791193b65a@nixpkgs.nixlore.dev>
In-Reply-To: <387029@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029/commits/6a791193b65a25c232f88ed408869d585d95d053
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/hddfancontrol.nix       | 54 ++++++++++++-------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index 8705109dd035..942425d63f7e 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -7,16 +7,24 @@
 
 let
   cfg = config.services.hddfancontrol;
-  types = lib.types;
 in
 
 {
-  options = {
+  meta.maintainers = with lib.maintainers; [ philipwilk ];
+
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "hddfancontrol"
+      "smartctl"
+    ] "Smartctl is now automatically used when necessary, which makes this option redundant")
+  ];
 
+  options = {
     services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";
 
     services.hddfancontrol.disks = lib.mkOption {
-      type = with types; listOf path;
+      type = lib.types.listOf lib.types.path;
       default = [ ];
       description = ''
         Drive(s) to get temperature from
@@ -25,32 +33,37 @@ in
     };
 
     services.hddfancontrol.pwmPaths = lib.mkOption {
-      type = with types; listOf path;
+      type = lib.types.listOf lib.types.path;
       default = [ ];
       description = ''
-        PWM filepath(s) to control fan speed (under /sys)
+        PWM filepath(s) to control fan speed (under /sys), followed by initial and fan-stop PWM values
       '';
-      example = [ "/sys/class/hwmon/hwmon2/pwm1" ];
+      example = [ "/sys/class/hwmon/hwmon2/pwm1:30:10" ];
     };
 
-    services.hddfancontrol.smartctl = lib.mkOption {
-      type = types.bool;
-      default = false;
+    services.hddfancontrol.logVerbosity = lib.mkOption {
+      type = lib.types.enum [
+        "TRACE"
+        "DEBUG"
+        "INFO"
+        "WARN"
+        "ERROR"
+      ];
+      default = "INFO";
       description = ''
-        Probe temperature using smartctl instead of hddtemp or hdparm
+        Verbosity of the log level
       '';
     };
 
     services.hddfancontrol.extraArgs = lib.mkOption {
-      type = with types; listOf str;
+      type = lib.types.listOf lib.types.str;
       default = [ ];
       description = ''
         Extra commandline arguments for hddfancontrol
       '';
       example = [
-        "--pwm-start-value=32"
-        "--pwm-stop-value=0"
-        "--spin-down-time=900"
+        "--min-fan-speed-prct=10"
+        "--interval=1min"
       ];
     };
   };
@@ -62,19 +75,22 @@ in
         cfg.disks
         [ "-p" ]
         cfg.pwmPaths
-        (lib.optional cfg.smartctl "--smartctl")
         cfg.extraArgs
       ];
     in
     {
       systemd.packages = [ pkgs.hddfancontrol ];
 
+      hardware.sensor.hddtemp = {
+        enable = true;
+        drives = cfg.disks;
+      };
+
       systemd.services.hddfancontrol = {
         wantedBy = [ "multi-user.target" ];
-        environment.HDDFANCONTROL_ARGS = lib.escapeShellArgs args;
-        serviceConfig = {
-          # Hardening
-          PrivateNetwork = true;
+        environment = {
+          HDDFANCONTROL_LOG_LEVEL = cfg.logVerbosity;
+          HDDFANCONTROL_DAEMON_ARGS = lib.escapeShellArgs args;
         };
       };
     }
