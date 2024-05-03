From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/prometheus.exporters.pgbouncer: fix escaping connectionStringFile in shell arguments
Date: Fri, 03 May 2024 03:47:48 +0000
Message-ID: <308700.patch.63caf38e3378@nixpkgs.nixlore.dev>
In-Reply-To: <308700@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700/commits/63caf38e3378b444399180647233abb6e97d20f1
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/pgbouncer.nix        | 65 ++++++++++---------
 1 file changed, 33 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix b/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix
index 2176cf2dee55..9cd261099a95 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix
@@ -4,15 +4,21 @@ let
   cfg = config.services.prometheus.exporters.pgbouncer;
   inherit (lib)
     mkOption
+    mkPackageOption
     types
     optionals
+    optionalString
+    getExe
+    getExe'
     escapeShellArg
+    escapeShellArgs
     concatStringsSep
     ;
 in
 {
   port = 9127;
   extraOpts = {
+    package = mkPackageOption pkgs "prometheus-pgbouncer-exporter" { };
 
     telemetryPath = mkOption {
       type = types.str;
@@ -85,7 +91,7 @@ in
     };
 
     logLevel = mkOption {
-      type = types.enum ["debug" "info" "warn" "error" ];
+      type = types.enum [ "debug" "info" "warn" "error" ];
       default = "info";
       description = ''
         Only log messages with the given severity or above.
@@ -93,7 +99,7 @@ in
     };
 
     logFormat = mkOption {
-      type = types.enum ["logfmt" "json"];
+      type = types.enum [ "logfmt" "json" ];
       default = "logfmt";
       description = ''
         Output format of log messages. One of: [logfmt, json]
@@ -120,35 +126,30 @@ in
 
   serviceOpts = {
     after = [ "pgbouncer.service" ];
-      serviceConfig = let
-      startScript = pkgs.writeShellScriptBin "pgbouncer-start" "${concatStringsSep " " ([
-            "${pkgs.prometheus-pgbouncer-exporter}/bin/pgbouncer_exporter"
-            "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}"
-            "--pgBouncer.connectionString ${if cfg.connectionStringFile != null then
-            "$(head -n1 ${cfg.connectionStringFile})" else "${escapeShellArg cfg.connectionString}"}"
-          ]
-            ++ optionals (cfg.telemetryPath != null) [
-            "--web.telemetry-path ${escapeShellArg cfg.telemetryPath}"
-          ]
-            ++ optionals (cfg.pidFile != null) [
-            "--pgBouncer.pid-file= ${escapeShellArg cfg.pidFile}"
-          ]
-            ++ optionals (cfg.logLevel != null) [
-            "--log.level ${escapeShellArg cfg.logLevel}"
-          ]
-            ++ optionals (cfg.logFormat != null) [
-            "--log.format ${escapeShellArg cfg.logFormat}"
-          ]
-            ++ optionals (cfg.webSystemdSocket != false) [
-            "--web.systemd-socket ${escapeShellArg cfg.webSystemdSocket}"
-          ]
-            ++ optionals (cfg.webConfigFile != null) [
-            "--web.config.file ${escapeShellArg cfg.webConfigFile}"
-          ]
-            ++ cfg.extraFlags)}";
-      in
-      {
-        ExecStart = "${startScript}/bin/pgbouncer-start";
-      };
+    script = optionalString (cfg.connectionStringFile != null) ''
+      connectionString=$(${escapeShellArgs [
+        (getExe' pkgs.coreutils "cat") "--" cfg.connectionStringFile
+      ]})
+    '' + concatStringsSep " " ([
+      "exec -- ${escapeShellArg (getExe cfg.package)}"
+      "--web.listen-address ${cfg.listenAddress}:${toString cfg.port}"
+      "--pgBouncer.connectionString ${if cfg.connectionStringFile != null
+          then "\"$connectionString\""
+          else "${escapeShellArg cfg.connectionString}"}"
+    ] ++ optionals (cfg.telemetryPath != null) [
+      "--web.telemetry-path ${escapeShellArg cfg.telemetryPath}"
+    ] ++ optionals (cfg.pidFile != null) [
+      "--pgBouncer.pid-file ${escapeShellArg cfg.pidFile}"
+    ] ++ optionals (cfg.logLevel != null) [
+      "--log.level ${escapeShellArg cfg.logLevel}"
+    ] ++ optionals (cfg.logFormat != null) [
+      "--log.format ${escapeShellArg cfg.logFormat}"
+    ] ++ optionals (cfg.webSystemdSocket != false) [
+      "--web.systemd-socket ${escapeShellArg cfg.webSystemdSocket}"
+    ] ++ optionals (cfg.webConfigFile != null) [
+      "--web.config.file ${escapeShellArg cfg.webConfigFile}"
+    ] ++ cfg.extraFlags);
+
+    serviceConfig.RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
   };
 }
