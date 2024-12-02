From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] nixos/services.thelounge: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:16 +0000
Message-ID: <361257.patch.a4fce70ddc4a@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/a4fce70ddc4a76b499fc9deeeccb4678743a2017
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/thelounge.nix | 43 +++++++++----------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index 96fa9a41bf6e..75c23e352311 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -1,7 +1,4 @@
 { pkgs, lib, config, ... }:
-
-with lib;
-
 let
   cfg = config.services.thelounge;
   dataDir = "/var/lib/thelounge";
@@ -9,28 +6,28 @@ let
     { inherit (cfg) public port; } // cfg.extraConfig
   );
   pluginManifest = {
-    dependencies = builtins.listToAttrs (builtins.map (pkg: { name = getName pkg; value = getVersion pkg; }) cfg.plugins);
+    dependencies = builtins.listToAttrs (builtins.map (pkg: { name = lib.getName pkg; value = lib.getVersion pkg; }) cfg.plugins);
   };
   plugins = pkgs.runCommand "thelounge-plugins" {
     preferLocalBuild = true;
   } ''
     mkdir -p $out/node_modules
-    echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
-    ${concatMapStringsSep "\n" (pkg: ''
-    ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
+    echo ${lib.escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
+    ${lib.concatMapStringsSep "\n" (pkg: ''
+    ln -s ${pkg}/lib/node_modules/${lib.getName pkg} $out/node_modules/${lib.getName pkg}
     '') cfg.plugins}
   '';
 in
 {
-  imports = [ (mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public` to follow upstream changes.") ];
+  imports = [ (lib.mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public` to follow upstream changes.") ];
 
   options.services.thelounge = {
-    enable = mkEnableOption "The Lounge web IRC client";
+    enable = lib.mkEnableOption "The Lounge web IRC client";
 
-    package = mkPackageOption pkgs "thelounge" { };
+    package = lib.mkPackageOption pkgs "thelounge" { };
 
-    public = mkOption {
-      type = types.bool;
+    public = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Make your The Lounge instance public.
@@ -41,16 +38,16 @@ in
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 9000;
       description = "TCP port to listen on for http connections.";
     };
 
-    extraConfig = mkOption {
+    extraConfig = lib.mkOption {
       default = { };
-      type = types.attrs;
-      example = literalExpression ''
+      type = lib.types.attrs;
+      example = lib.literalExpression ''
         {
           reverseProxy = true;
           defaults = {
@@ -71,10 +68,10 @@ in
       '';
     };
 
-    plugins = mkOption {
+    plugins = lib.mkOption {
       default = [ ];
-      type = types.listOf types.package;
-      example = literalExpression "[ pkgs.theLoungePlugins.themes.solarized ]";
+      type = lib.types.listOf lib.types.package;
+      example = lib.literalExpression "[ pkgs.theLoungePlugins.themes.solarized ]";
       description = ''
         The Lounge plugins to install. Plugins can be found in
         `pkgs.theLoungePlugins.plugins` and `pkgs.theLoungePlugins.themes`.
@@ -82,7 +79,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.thelounge = {
       description = "The Lounge service user";
       group = "thelounge";
@@ -95,11 +92,11 @@ in
       description = "The Lounge web IRC client";
       wantedBy = [ "multi-user.target" ];
       preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
-      environment.THELOUNGE_PACKAGES = mkIf (cfg.plugins != [ ]) "${plugins}";
+      environment.THELOUNGE_PACKAGES = lib.mkIf (cfg.plugins != [ ]) "${plugins}";
       serviceConfig = {
         User = "thelounge";
         StateDirectory = baseNameOf dataDir;
-        ExecStart = "${getExe cfg.package} start";
+        ExecStart = "${lib.getExe cfg.package} start";
       };
     };
 
