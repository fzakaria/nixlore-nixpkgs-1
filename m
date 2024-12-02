From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/48] nixos/services.trickster: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:24 +0000
Message-ID: <361257.patch.d97429ac6066@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/d97429ac606657b07b7442a2dac0fbcc4edf4d28
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/trickster.nix | 53 +++++++++----------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/trickster.nix b/nixos/modules/services/networking/trickster.nix
index 21649f0303f3..d0131da6720a 100644
--- a/nixos/modules/services/networking/trickster.nix
+++ b/nixos/modules/services/networking/trickster.nix
@@ -1,85 +1,82 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.trickster;
 in
 {
   imports = [
-    (mkRenamedOptionModule [ "services" "trickster" "origin" ] [ "services" "trickster" "origin-url" ])
+    (lib.mkRenamedOptionModule [ "services" "trickster" "origin" ] [ "services" "trickster" "origin-url" ])
   ];
 
   options = {
     services.trickster = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable Trickster.
         '';
       };
 
-      package = mkPackageOption pkgs "trickster" { };
+      package = lib.mkPackageOption pkgs "trickster" { };
 
-      configFile = mkOption {
-        type = types.nullOr types.path;
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           Path to configuration file.
         '';
       };
 
-      instance-id = mkOption {
-        type = types.nullOr types.int;
+      instance-id = lib.mkOption {
+        type = lib.types.nullOr lib.types.int;
         default = null;
         description = ''
           Instance ID for when running multiple processes (default null).
         '';
       };
 
-      log-level = mkOption {
-        type = types.str;
+      log-level = lib.mkOption {
+        type = lib.types.str;
         default = "info";
         description = ''
           Level of Logging to use (debug, info, warn, error) (default "info").
         '';
       };
 
-      metrics-port = mkOption {
-        type = types.port;
+      metrics-port = lib.mkOption {
+        type = lib.types.port;
         default = 8082;
         description = ''
           Port that the /metrics endpoint will listen on.
         '';
       };
 
-      origin-type = mkOption {
-        type = types.enum [ "prometheus" "influxdb" ];
+      origin-type = lib.mkOption {
+        type = lib.types.enum [ "prometheus" "influxdb" ];
         default = "prometheus";
         description = ''
           Type of origin (prometheus, influxdb)
         '';
       };
 
-      origin-url = mkOption {
-        type = types.str;
+      origin-url = lib.mkOption {
+        type = lib.types.str;
         default = "http://prometheus:9090";
         description = ''
           URL to the Origin. Enter it like you would in grafana, e.g., http://prometheus:9090 (default http://prometheus:9090).
         '';
       };
 
-      profiler-port = mkOption {
-        type = types.nullOr types.port;
+      profiler-port = lib.mkOption {
+        type = lib.types.nullOr lib.types.port;
         default = null;
         description = ''
           Port that the /debug/pprof endpoint will listen on.
         '';
       };
 
-      proxy-port = mkOption {
-        type = types.port;
+      proxy-port = lib.mkOption {
+        type = lib.types.port;
         default = 9090;
         description = ''
           Port that the Proxy server will listen on.
@@ -89,7 +86,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.trickster = {
       description = "Reverse proxy cache and time series dashboard accelerator";
       after = [ "network.target" ];
@@ -103,9 +100,9 @@ in
           -origin-type ${cfg.origin-type} \
           -origin-url ${cfg.origin-url} \
           -proxy-port ${toString cfg.proxy-port} \
-          ${optionalString (cfg.configFile != null) "-config ${cfg.configFile}"} \
-          ${optionalString (cfg.profiler-port != null) "-profiler-port ${cfg.profiler-port}"} \
-          ${optionalString (cfg.instance-id != null) "-instance-id ${cfg.instance-id}"}
+          ${lib.optionalString (cfg.configFile != null) "-config ${cfg.configFile}"} \
+          ${lib.optionalString (cfg.profiler-port != null) "-profiler-port ${cfg.profiler-port}"} \
+          ${lib.optionalString (cfg.instance-id != null) "-instance-id ${cfg.instance-id}"}
         '';
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
@@ -113,6 +110,6 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ _1000101 ];
+  meta.maintainers = with lib.maintainers; [ _1000101 ];
 
 }
