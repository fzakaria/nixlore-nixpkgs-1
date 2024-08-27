From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/53] nixos/services.rss-bridge: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:22 +0000
Message-ID: <337799.patch.771f010d523b@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/771f010d523b2f47ff12d131a18ff52963446a58
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-apps/rss-bridge.nix  | 49 +++++++++----------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
index f375635c94b6..b452f4601f52 100644
--- a/nixos/modules/services/web-apps/rss-bridge.nix
+++ b/nixos/modules/services/web-apps/rss-bridge.nix
@@ -4,7 +4,6 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.services.rss-bridge;
 
@@ -28,7 +27,7 @@ let
 in
 {
   imports = [
-    (mkRenamedOptionModule
+    (lib.mkRenamedOptionModule
       [ "services" "rss-bridge" "whitelist" ]
       [ "services" "rss-bridge" "config" "system" "enabled_bridges" ]
     )
@@ -36,26 +35,26 @@ in
 
   options = {
     services.rss-bridge = {
-      enable = mkEnableOption "rss-bridge";
+      enable = lib.mkEnableOption "rss-bridge";
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "nginx";
         description = ''
           User account under which both the service and the web-application run.
         '';
       };
 
-      group = mkOption {
-        type = types.str;
+      group = lib.mkOption {
+        type = lib.types.str;
         default = "nginx";
         description = ''
           Group under which the web-application run.
         '';
       };
 
-      pool = mkOption {
-        type = types.str;
+      pool = lib.mkOption {
+        type = lib.types.str;
         default = poolName;
         description = ''
           Name of existing phpfpm pool that is used to run web-application.
@@ -64,8 +63,8 @@ in
         '';
       };
 
-      dataDir = mkOption {
-        type = types.str;
+      dataDir = lib.mkOption {
+        type = lib.types.str;
         default = "/var/lib/rss-bridge";
         description = ''
           Location in which cache directory will be created.
@@ -73,36 +72,36 @@ in
         '';
       };
 
-      virtualHost = mkOption {
-        type = types.nullOr types.str;
+      virtualHost = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = "rss-bridge";
         description = ''
           Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
         '';
       };
 
-      config = mkOption {
-        type = types.submodule {
+      config = lib.mkOption {
+        type = lib.types.submodule {
           freeformType = (pkgs.formats.ini { }).type;
           options = {
             system = {
-              enabled_bridges = mkOption {
-                type = with types; nullOr (either str (listOf str));
+              enabled_bridges = lib.mkOption {
+                type = with lib.types; nullOr (either str (listOf str));
                 description = "Only enabled bridges are available for feed production";
                 default = null;
               };
             };
             FileCache = {
-              path = mkOption {
-                type = types.str;
+              path = lib.mkOption {
+                type = lib.types.str;
                 description = "Directory where to store cache files (if cache.type = \"file\").";
                 default = "${cfg.dataDir}/cache/";
-                defaultText = options.literalExpression "\${config.services.rss-bridge.dataDir}/cache/";
+                defaultText = lib.literalExpression "\${config.services.rss-bridge.dataDir}/cache/";
               };
             };
           };
         };
-        example = options.literalExpression ''
+        example = lib.literalExpression ''
           {
             system.enabled_bridges = [ "*" ];
             error = {
@@ -123,11 +122,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.phpfpm.pools = mkIf (cfg.pool == poolName) {
+  config = lib.mkIf cfg.enable {
+    services.phpfpm.pools = lib.mkIf (cfg.pool == poolName) {
       ${poolName} = {
         user = cfg.user;
-        settings = mapAttrs (name: mkDefault) {
+        settings = lib.mapAttrs (name: lib.mkDefault) {
           "listen.owner" = cfg.user;
           "listen.group" = cfg.user;
           "listen.mode" = "0600";
@@ -150,7 +149,7 @@ in
       };
     };
 
-    services.nginx = mkIf (cfg.virtualHost != null) {
+    services.nginx = lib.mkIf (cfg.virtualHost != null) {
       enable = true;
       virtualHosts = {
         ${cfg.virtualHost} = {
