From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] nixos/services.grocy: remove `with lib;`
Date: Sun, 29 Dec 2024 20:55:37 +0000
Message-ID: <369234.patch.c57033824191@nixpkgs.nixlore.dev>
In-Reply-To: <369234@nixpkgs.nixlore.dev>
References: <369234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369234/commits/c57033824191b001c6cffe3e2176a95a03184fa6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/grocy.nix | 49 +++++++++++------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index 23e5844e1761..6caaa2951604 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -4,27 +4,24 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.grocy;
 in
 {
   options.services.grocy = {
-    enable = mkEnableOption "grocy";
+    enable = lib.mkEnableOption "grocy";
 
-    package = mkPackageOption pkgs "grocy" { };
+    package = lib.mkPackageOption pkgs "grocy" { };
 
-    hostName = mkOption {
-      type = types.str;
+    hostName = lib.mkOption {
+      type = lib.types.str;
       description = ''
         FQDN for the grocy instance.
       '';
     };
 
-    nginx.enableSSL = mkOption {
-      type = types.bool;
+    nginx.enableSSL = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         Whether or not to enable SSL (with ACME and let's encrypt)
@@ -32,9 +29,9 @@ in
       '';
     };
 
-    phpfpm.settings = mkOption {
+    phpfpm.settings = lib.mkOption {
       type =
-        with types;
+        with lib.types;
         attrsOf (oneOf [
           int
           str
@@ -58,8 +55,8 @@ in
       '';
     };
 
-    dataDir = mkOption {
-      type = types.str;
+    dataDir = lib.mkOption {
+      type = lib.types.str;
       default = "/var/lib/grocy";
       description = ''
         Home directory of the `grocy` user which contains
@@ -68,8 +65,8 @@ in
     };
 
     settings = {
-      currency = mkOption {
-        type = types.str;
+      currency = lib.mkOption {
+        type = lib.types.str;
         default = "USD";
         example = "EUR";
         description = ''
@@ -77,8 +74,8 @@ in
         '';
       };
 
-      culture = mkOption {
-        type = types.enum [
+      culture = lib.mkOption {
+        type = lib.types.enum [
           "de"
           "en"
           "da"
@@ -103,16 +100,16 @@ in
       };
 
       calendar = {
-        showWeekNumber = mkOption {
+        showWeekNumber = lib.mkOption {
           default = true;
-          type = types.bool;
+          type = lib.types.bool;
           description = ''
             Show the number of the weeks in the calendar views.
           '';
         };
-        firstDayOfWeek = mkOption {
+        firstDayOfWeek = lib.mkOption {
           default = null;
-          type = types.nullOr (types.enum (range 0 6));
+          type = lib.types.nullOr (lib.types.enum (lib.range 0 6));
           description = ''
             Which day of the week (0=Sunday, 1=Monday etc.) should be the
             first day.
@@ -122,13 +119,13 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.etc."grocy/config.php".text = ''
       <?php
       Setting('CULTURE', '${cfg.settings.culture}');
       Setting('CURRENCY', '${cfg.settings.currency}');
       Setting('CALENDAR_FIRST_DAY_OF_WEEK', '${toString cfg.settings.calendar.firstDayOfWeek}');
-      Setting('CALENDAR_SHOW_WEEK_OF_YEAR', ${boolToString cfg.settings.calendar.showWeekNumber});
+      Setting('CALENDAR_SHOW_WEEK_OF_YEAR', ${lib.boolToString cfg.settings.calendar.showWeekNumber});
     '';
 
     users.users.grocy = {
@@ -176,7 +173,7 @@ in
 
     services.nginx = {
       enable = true;
-      virtualHosts."${cfg.hostName}" = mkMerge [
+      virtualHosts."${cfg.hostName}" = lib.mkMerge [
         {
           root = "${cfg.package}/public";
           locations."/".extraConfig = ''
@@ -202,7 +199,7 @@ in
             try_files $uri /index.php;
           '';
         }
-        (mkIf cfg.nginx.enableSSL {
+        (lib.mkIf cfg.nginx.enableSSL {
           enableACME = true;
           forceSSL = true;
         })
@@ -211,7 +208,7 @@ in
   };
 
   meta = {
-    maintainers = with maintainers; [ ];
+    maintainers = with lib.maintainers; [ ];
     doc = ./grocy.md;
   };
 }
