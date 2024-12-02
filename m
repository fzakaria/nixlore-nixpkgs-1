From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] nixos/services.stubby: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:05 +0000
Message-ID: <361257.patch.6be61524e554@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/6be61524e554e4b0ddd687035010ff39f8897d23
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stubby.nix | 23 +++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
index 0898daab0dae..72ad26aaf058 100644
--- a/nixos/modules/services/networking/stubby.nix
+++ b/nixos/modules/services/networking/stubby.nix
@@ -1,16 +1,13 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.stubby;
   settingsFormat = pkgs.formats.yaml { };
   confFile = settingsFormat.generate "stubby.yml" cfg.settings;
 in {
   imports = [
-    (mkRemovedOptionModule [ "stubby" "debugLogging" ] "Use services.stubby.logLevel = \"debug\"; instead.")
+    (lib.mkRemovedOptionModule [ "stubby" "debugLogging" ] "Use services.stubby.logLevel = \"debug\"; instead.")
   ] ++ map (x:
-    (mkRemovedOptionModule [ "services" "stubby" x ]
+    (lib.mkRemovedOptionModule [ "services" "stubby" x ]
       "Stubby configuration moved to services.stubby.settings.")) [
         "authenticationMode"
         "fallbackProtocols"
@@ -25,10 +22,10 @@ in {
   options = {
     services.stubby = {
 
-      enable = mkEnableOption "Stubby DNS resolver";
+      enable = lib.mkEnableOption "Stubby DNS resolver";
 
-      settings = mkOption {
-        type = types.attrsOf settingsFormat.type;
+      settings = lib.mkOption {
+        type = lib.types.attrsOf settingsFormat.type;
         example = lib.literalExpression ''
           pkgs.stubby.passthru.settingsExample // {
             upstream_recursive_servers = [{
@@ -62,17 +59,17 @@ in {
           info = 6;
           debug = 7;
         };
-      in mkOption {
+      in lib.mkOption {
         default = null;
-        type = types.nullOr (types.enum (attrNames logLevels ++ attrValues logLevels));
-        apply = v: if isString v then logLevels.${v} else v;
+        type = lib.types.nullOr (lib.types.enum (lib.attrNames logLevels ++ lib.attrValues logLevels));
+        apply = v: if lib.isString v then logLevels.${v} else v;
         description = "Log verbosity (syslog keyword or level).";
       };
 
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [{
       assertion =
         (cfg.settings.resolution_type or "") == "GETDNS_RESOLUTION_STUB";
@@ -94,7 +91,7 @@ in {
         Type = "notify";
         AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
-        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile} ${optionalString (cfg.logLevel != null) "-v ${toString cfg.logLevel}"}";
+        ExecStart = "${pkgs.stubby}/bin/stubby -C ${confFile} ${lib.optionalString (cfg.logLevel != null) "-v ${toString cfg.logLevel}"}";
         DynamicUser = true;
         CacheDirectory = "stubby";
       };
