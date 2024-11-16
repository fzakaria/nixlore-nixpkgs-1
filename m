From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-postfix-exporter: add package option and format
Date: Sat, 16 Nov 2024 20:55:51 +0000
Message-ID: <356564.patch.7df67599ea83@nixpkgs.nixlore.dev>
In-Reply-To: <356564@nixpkgs.nixlore.dev>
References: <356564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356564/commits/7df67599ea839982978a4c2c53a9fd34d69c53d0
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/postfix.nix          | 34 +++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
index 7aa3622f16d6..fdd7a0453603 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, options, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.services.prometheus.exporters.postfix;
@@ -14,6 +19,7 @@ in
 {
   port = 9154;
   extraOpts = {
+    package = lib.mkPackageOption pkgs "prometheus-postfix-exporter" { };
     group = mkOption {
       type = types.str;
       description = ''
@@ -88,18 +94,26 @@ in
       RestrictAddressFamilies = [ "AF_UNIX" ];
       SupplementaryGroups = mkIf cfg.systemd.enable [ "systemd-journal" ];
       ExecStart = ''
-        ${pkgs.prometheus-postfix-exporter}/bin/postfix_exporter \
+        ${lib.getExe cfg.package} \
           --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
           --web.telemetry-path ${cfg.telemetryPath} \
           --postfix.showq_path ${escapeShellArg cfg.showqPath} \
-          ${concatStringsSep " \\\n  " (cfg.extraFlags
-          ++ optional cfg.systemd.enable "--systemd.enable"
-          ++ optional cfg.systemd.enable (if cfg.systemd.slice != null
-                                          then "--systemd.slice ${cfg.systemd.slice}"
-                                          else "--systemd.unit ${cfg.systemd.unit}")
-          ++ optional (cfg.systemd.enable && (cfg.systemd.journalPath != null))
-                       "--systemd.journal_path ${escapeShellArg cfg.systemd.journalPath}"
-          ++ optional (!cfg.systemd.enable) "--postfix.logfile_path ${escapeShellArg cfg.logfilePath}")}
+          ${
+            concatStringsSep " \\\n  " (
+              cfg.extraFlags
+              ++ optional cfg.systemd.enable "--systemd.enable"
+              ++ optional cfg.systemd.enable (
+                if cfg.systemd.slice != null then
+                  "--systemd.slice ${cfg.systemd.slice}"
+                else
+                  "--systemd.unit ${cfg.systemd.unit}"
+              )
+              ++ optional (
+                cfg.systemd.enable && (cfg.systemd.journalPath != null)
+              ) "--systemd.journal_path ${escapeShellArg cfg.systemd.journalPath}"
+              ++ optional (!cfg.systemd.enable) "--postfix.logfile_path ${escapeShellArg cfg.logfilePath}"
+            )
+          }
       '';
     };
   };
