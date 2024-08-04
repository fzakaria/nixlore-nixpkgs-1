From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openthread-border-router: add systemd service hardening
Date: Sun, 04 Aug 2024 17:03:56 +0000
Message-ID: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296/commits/0c4c97066d555b7d27a0a56ee400130ec51f02ee
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openthread-border-router.nix              | 105 ++++++++++++------
 1 file changed, 72 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 52f332055e9a..5aaa5daff778 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -40,16 +40,7 @@ in
     };
 
     logLevel = lib.mkOption {
-      type = lib.types.enum [
-        "emerg"
-        "alert"
-        "crit"
-        "err"
-        "warning"
-        "notice"
-        "info"
-        "debug"
-      ];
+      type = lib.types.enum (lib.attrNames logLevelMappings);
       default = "err";
       description = "The level to use when logging messages";
     };
@@ -65,7 +56,7 @@ in
       listenPort = lib.mkOption {
         type = lib.types.port;
         default = 8081;
-        description = "The port on which to listen for REST API requests";
+        description = "The port on which to listen for REST API requests. Warning: the web interface relie on this value being set to 8081";
       };
     };
 
@@ -88,8 +79,7 @@ in
     radio = {
       device = lib.mkOption {
         type = lib.types.path;
-        default = "/dev/ttyUSB0";
-        description = "The device name of the serial port of the radio device. Ignored if services.openthread-border-router.radio.url is set.";
+        description = "The device name of the serial port of the radio device. Ignored if {option}`services.openthread-border-router.radio.url` is set.";
       };
 
       baudRate = lib.mkOption {
@@ -121,12 +111,17 @@ in
         type = lib.types.listOf lib.types.str;
         default = [ ];
         description = "Extra devices to add to the radio device";
-        example = "[ \"trel://eth0\" ]";
+        example = [ "trel://eth0" ];
       };
     };
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = (lib.optional (cfg.web.enable && cfg.rest.listenPort != 8081)) ''
+      The openthread-border-router web interface is hardcoded to talk to the REST API on port 8081, but its
+      port has been changed to ${toString cfg.rest.listenPort}. Some features will be broken.
+    '';
+
     services.openthread-border-router.radio.url = lib.mkDefault (
       "spinel+hdlc+uart://${cfg.radio.device}?"
       + lib.concatStringsSep "&" (
@@ -176,17 +171,19 @@ in
           ExecStartPre = "${lib.getExe' cfg.package "otbr-firewall"} start";
           ExecStart = (
             lib.concatStringsSep " " (
-              [ (lib.getExe' cfg.package "otbr-agent") ]
-              ++ [
-                "--verbose"
-                "--backbone-ifname ${cfg.backboneInterface}"
-                "--thread-ifname ${cfg.interfaceName}"
-                "--debug-level ${toString logLevel}"
+              lib.concatLists [
+                [
+                  (lib.getExe' cfg.package "otbr-agent")
+                  "--verbose"
+                  "--backbone-ifname ${cfg.backboneInterface}"
+                  "--thread-ifname ${cfg.interfaceName}"
+                  "--debug-level ${toString logLevel}"
+                ]
+                (lib.optional (cfg.rest.listenPort != 0) "--rest-listen-port ${toString cfg.rest.listenPort}")
+                (lib.optional (cfg.rest.listenAddress != "") "--rest-listen-address ${cfg.rest.listenAddress}")
+                [ cfg.radio.url ]
+                cfg.radio.extraDevices
               ]
-              ++ lib.optional (cfg.rest.listenPort != 0) "--rest-listen-port ${toString cfg.rest.listenPort}"
-              ++ lib.optional (cfg.rest.listenAddress != "") "--rest-listen-address ${cfg.rest.listenAddress}"
-              ++ [ cfg.radio.url ]
-              ++ cfg.radio.extraDevices
             )
           );
           ExecStopPost = "${lib.getExe' cfg.package "otbr-firewall"} stop";
@@ -194,6 +191,24 @@ in
           Restart = "on-failure";
           RestartSec = 5;
           RestartPreventExitStatus = "SIGKILL";
+
+          # Hardening options (not present in upstream service definitions)
+          StateDirectory = "thread";
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          NoNewPrivileges = true;
+          LockPersonality = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+
+          CapabilityBoundingSet = [
+            "CAP_NET_ADMIN"
+            "CAP_NET_RAW"
+          ];
         };
         path = [
           pkgs.ipset
@@ -203,23 +218,47 @@ in
 
       # Sync with: src/web/otbr-web.service.in
       otbr-web = lib.mkIf cfg.web.enable {
-        description = "OpenThread Border Router Web";
+        description = "OpenThread Border Router Web Interface";
         after = [ "otbr-agent.service" ];
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           ExecStart = (
             lib.concatStringsSep " " (
-              [
-                (lib.getExe' cfg.package "otbr-web")
-                "-I"
-                "${cfg.interfaceName}"
-                "-d"
-                "${toString logLevel}"
+              lib.concatLists [
+                [
+                  (lib.getExe' cfg.package "otbr-web")
+                  "-I"
+                  "${cfg.interfaceName}"
+                  "-d"
+                  "${toString logLevel}"
+                ]
+                (lib.optional (cfg.web.listenAddress != "") "-a ${cfg.web.listenAddress}")
+                (lib.optional (cfg.web.listenPort != 0) "-p ${toString cfg.web.listenPort}")
               ]
-              ++ lib.optional (cfg.web.listenAddress != "") "-a ${cfg.web.listenAddress}"
-              ++ lib.optional (cfg.web.listenPort != 0) "-p ${toString cfg.web.listenPort}"
             )
           );
+
+          # Hardening options (not present in upstream service definitions)
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          ProtectKernelLogs = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          NoNewPrivileges = true;
+          LockPersonality = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RestrictNamespaces = true;
+          SystemCallArchitectures = "native";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          CapabilityBoundingSet = "";
         };
       };
     };
