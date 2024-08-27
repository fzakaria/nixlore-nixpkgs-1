From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/53] nixos/services.wiki-js: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:29 +0000
Message-ID: <337799.patch.7c55647c0ce6@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/7c55647c0ce64a4fd088ce1d76c768db832158f0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wiki-js.nix | 49 ++++++++++-----------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 4c742c26afad..76fda54275bc 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -4,9 +4,6 @@
   config,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.wiki-js;
 
@@ -16,10 +13,10 @@ let
 in
 {
   options.services.wiki-js = {
-    enable = mkEnableOption "wiki-js";
+    enable = lib.mkEnableOption "wiki-js";
 
-    environmentFile = mkOption {
-      type = types.nullOr types.path;
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/root/wiki-js.env";
       description = ''
@@ -27,39 +24,39 @@ in
       '';
     };
 
-    stateDirectoryName = mkOption {
+    stateDirectoryName = lib.mkOption {
       default = "wiki-js";
-      type = types.str;
+      type = lib.types.str;
       description = ''
         Name of the directory in {file}`/var/lib`.
       '';
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       default = { };
-      type = types.submodule {
+      type = lib.types.submodule {
         freeformType = format.type;
         options = {
-          port = mkOption {
-            type = types.port;
+          port = lib.mkOption {
+            type = lib.types.port;
             default = 3000;
             description = ''
               TCP port the process should listen to.
             '';
           };
 
-          bindIP = mkOption {
+          bindIP = lib.mkOption {
             default = "0.0.0.0";
-            type = types.str;
+            type = lib.types.str;
             description = ''
               IPs the service should listen to.
             '';
           };
 
           db = {
-            type = mkOption {
+            type = lib.mkOption {
               default = "postgres";
-              type = types.enum [
+              type = lib.types.enum [
                 "postgres"
                 "mysql"
                 "mariadb"
@@ -72,25 +69,25 @@ in
                 production use.
               '';
             };
-            host = mkOption {
-              type = types.str;
+            host = lib.mkOption {
+              type = lib.types.str;
               example = "/run/postgresql";
               description = ''
                 Hostname or socket-path to connect to.
               '';
             };
-            db = mkOption {
+            db = lib.mkOption {
               default = "wiki";
-              type = types.str;
+              type = lib.types.str;
               description = ''
                 Name of the database to use.
               '';
             };
           };
 
-          logLevel = mkOption {
+          logLevel = lib.mkOption {
             default = "info";
-            type = types.enum [
+            type = lib.types.enum [
               "error"
               "warn"
               "info"
@@ -103,7 +100,7 @@ in
             '';
           };
 
-          offline = mkEnableOption "offline mode" // {
+          offline = lib.mkEnableOption "offline mode" // {
             description = ''
               Disable latest file updates and enable
               [sideloading](https://docs.requarks.io/install/sideload).
@@ -124,7 +121,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     services.wiki-js.settings.dataPath = "/var/lib/${cfg.stateDirectoryName}";
     systemd.services.wiki-js = {
       description = "A modern and powerful wiki app built on Node.js";
@@ -146,7 +143,7 @@ in
       '';
 
       serviceConfig = {
-        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         StateDirectory = cfg.stateDirectoryName;
         WorkingDirectory = "/var/lib/${cfg.stateDirectoryName}";
         DynamicUser = true;
@@ -156,5 +153,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ ma27 ];
+  meta.maintainers = with lib.maintainers; [ ma27 ];
 }
