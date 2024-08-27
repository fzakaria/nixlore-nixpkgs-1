From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/53] nixos/services.selfoss: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:23 +0000
Message-ID: <337799.patch.0d67e450ac0a@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/0d67e450ac0ae9a505ae394d3b811151435901b8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/selfoss.nix | 45 ++++++++++-----------
 1 file changed, 22 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 81701f2cc001..d64ef116b812 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -4,7 +4,6 @@
   pkgs,
   ...
 }:
-with lib;
 let
   cfg = config.services.selfoss;
 
@@ -33,18 +32,18 @@ in
 {
   options = {
     services.selfoss = {
-      enable = mkEnableOption "selfoss";
+      enable = lib.mkEnableOption "selfoss";
 
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "nginx";
         description = ''
           User account under which both the service and the web-application run.
         '';
       };
 
-      pool = mkOption {
-        type = types.str;
+      pool = lib.mkOption {
+        type = lib.types.str;
         default = "${poolName}";
         description = ''
           Name of existing phpfpm pool that is used to run web-application.
@@ -54,8 +53,8 @@ in
       };
 
       database = {
-        type = mkOption {
-          type = types.enum [
+        type = lib.mkOption {
+          type = lib.types.enum [
             "pgsql"
             "mysql"
             "sqlite"
@@ -66,24 +65,24 @@ in
           '';
         };
 
-        host = mkOption {
-          type = types.str;
+        host = lib.mkOption {
+          type = lib.types.str;
           default = "localhost";
           description = ''
             Host of the database (has no effect if type is "sqlite").
           '';
         };
 
-        name = mkOption {
-          type = types.str;
+        name = lib.mkOption {
+          type = lib.types.str;
           default = "tt_rss";
           description = ''
             Name of the existing database (has no effect if type is "sqlite").
           '';
         };
 
-        user = mkOption {
-          type = types.str;
+        user = lib.mkOption {
+          type = lib.types.str;
           default = "tt_rss";
           description = ''
             The database user. The user must exist and has access to
@@ -91,16 +90,16 @@ in
           '';
         };
 
-        password = mkOption {
-          type = types.nullOr types.str;
+        password = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The database user's password (has no effect if type is "sqlite").
           '';
         };
 
-        port = mkOption {
-          type = types.nullOr types.int;
+        port = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
           default = null;
           description = ''
             The database's port. If not set, the default ports will be
@@ -109,8 +108,8 @@ in
           '';
         };
       };
-      extraConfig = mkOption {
-        type = types.lines;
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
         default = "";
         description = ''
           Extra configuration added to config.ini
@@ -119,11 +118,11 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    services.phpfpm.pools = mkIf (cfg.pool == "${poolName}") {
+  config = lib.mkIf cfg.enable {
+    services.phpfpm.pools = lib.mkIf (cfg.pool == "${poolName}") {
       ${poolName} = {
         user = "nginx";
-        settings = mapAttrs (name: mkDefault) {
+        settings = lib.mapAttrs (name: lib.mkDefault) {
           "listen.owner" = "nginx";
           "listen.group" = "nginx";
           "listen.mode" = "0600";
