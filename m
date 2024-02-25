From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/traefik: use formats.toml to generate config
Date: Sun, 25 Feb 2024 21:08:42 +0000
Message-ID: <291432.patch.864cf7512626@nixpkgs.nixlore.dev>
In-Reply-To: <291432@nixpkgs.nixlore.dev>
References: <291432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291432/commits/864cf7512626c134b2dca472345d33d1b6b14757
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../modules/services/web-servers/traefik.nix  | 61 ++++---------------
 1 file changed, 13 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index fc9eb504ebf8..c5017adf7669 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -4,54 +4,12 @@ with lib;
 
 let
   cfg = config.services.traefik;
-  jsonValue = with types;
-    let
-      valueType = nullOr (oneOf [
-        bool
-        int
-        float
-        str
-        (lazyAttrsOf valueType)
-        (listOf valueType)
-      ]) // {
-        description = "JSON value";
-        emptyValue.value = { };
-      };
-    in valueType;
-  dynamicConfigFile = if cfg.dynamicConfigFile == null then
-    pkgs.runCommand "config.toml" {
-      buildInputs = [ pkgs.remarshal ];
-      preferLocalBuild = true;
-    } ''
-      remarshal -if json -of toml \
-        < ${
-          pkgs.writeText "dynamic_config.json"
-          (builtins.toJSON cfg.dynamicConfigOptions)
-        } \
-        > $out
-    ''
-  else
-    cfg.dynamicConfigFile;
-  staticConfigFile = if cfg.staticConfigFile == null then
-    pkgs.runCommand "config.toml" {
-      buildInputs = [ pkgs.yj ];
-      preferLocalBuild = true;
-    } ''
-      yj -jt -i \
-        < ${
-          pkgs.writeText "static_config.json" (builtins.toJSON
-            (recursiveUpdate cfg.staticConfigOptions {
-              providers.file.filename = "${dynamicConfigFile}";
-            }))
-        } \
-        > $out
-    ''
-  else
-    cfg.staticConfigFile;
+
+  configFormat = pkgs.formats.toml {};
 
   finalStaticConfigFile =
     if cfg.environmentFiles == []
-    then staticConfigFile
+    then cfg.staticConfigFile
     else "/run/traefik/config.toml";
 in {
   options.services.traefik = {
@@ -71,7 +29,7 @@ in {
       description = lib.mdDoc ''
         Static configuration for Traefik.
       '';
-      type = jsonValue;
+      type = configFormat.type;
       default = { entryPoints.http.address = ":80"; };
       example = {
         entryPoints.web.address = ":8080";
@@ -95,7 +53,7 @@ in {
       description = lib.mdDoc ''
         Dynamic configuration for Traefik.
       '';
-      type = jsonValue;
+      type = configFormat.type;
       default = { };
       example = {
         http.routers.router1 = {
@@ -140,6 +98,13 @@ in {
   };
 
   config = mkIf cfg.enable {
+    services.traefik = {
+      staticConfigOptions.providers.file.filename = cfg.dynamicConfigFile;
+
+      staticConfigFile = mkDefault (configFormat.generate "traefik-static.toml" cfg.staticConfigOptions);
+      dynamicConfigFile = mkDefault (configFormat.generate "traefik-dynamic.toml" cfg.dynamicConfigOptions);
+    };
+
     systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
 
     systemd.services.traefik = {
@@ -154,7 +119,7 @@ in {
         ExecStartPre = lib.optional (cfg.environmentFiles != [])
           (pkgs.writeShellScript "pre-start" ''
             umask 077
-            ${pkgs.envsubst}/bin/envsubst -i "${staticConfigFile}" > "${finalStaticConfigFile}"
+            ${pkgs.envsubst}/bin/envsubst -i "${cfg.staticConfigFile}" > "${finalStaticConfigFile}"
           '');
         ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
         Type = "simple";
