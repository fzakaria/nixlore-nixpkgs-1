From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos/services.odoo: remove `with lib;`
Date: Sun, 18 Aug 2024 13:16:36 +0000
Message-ID: <335603.patch.6b5ef2138abd@nixpkgs.nixlore.dev>
In-Reply-To: <335603@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603/commits/6b5ef2138abd8379f294813c49412f64d85c184e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/finance/odoo.nix | 37 ++++++++++++-------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 074617d35e3d..1414500389d6 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -1,7 +1,4 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.services.odoo;
   format = pkgs.formats.ini {};
@@ -9,35 +6,35 @@ in
 {
   options = {
     services.odoo = {
-      enable = mkEnableOption "odoo, an open source ERP and CRM system";
+      enable = lib.mkEnableOption "odoo, an open source ERP and CRM system";
 
-      package = mkPackageOption pkgs "odoo" { };
+      package = lib.mkPackageOption pkgs "odoo" { };
 
-      addons = mkOption {
-        type = with types; listOf package;
+      addons = lib.mkOption {
+        type = with lib.types; listOf package;
         default = [];
-        example = literalExpression "[ pkgs.odoo_enterprise ]";
+        example = lib.literalExpression "[ pkgs.odoo_enterprise ]";
         description = "Odoo addons.";
       };
 
-      autoInit = mkEnableOption "automatically initialize the DB";
+      autoInit = lib.mkEnableOption "automatically initialize the DB";
 
-      autoInitExtraFlags = mkOption {
-        type = with types; listOf str;
+      autoInitExtraFlags = lib.mkOption {
+        type = with lib.types; listOf str;
         default = [ ];
-        example = literalExpression /*nix*/ ''
+        example = lib.literalExpression /*nix*/ ''
           [ "--without-demo=all" ]
         '';
         description = "Extra flags passed to odoo when run for the first time by autoInit";
       };
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = format.type;
         default = {};
         description = ''
           Odoo configuration settings. For more details see <https://www.odoo.com/documentation/15.0/administration/install/deploy.html>
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           options = {
             db_user = "odoo";
             db_password="odoo";
@@ -45,18 +42,18 @@ in
         '';
       };
 
-      domain = mkOption {
-        type = with types; nullOr str;
+      domain = lib.mkOption {
+        type = with lib.types; nullOr str;
         description = "Domain to host Odoo with nginx";
         default = null;
       };
     };
   };
 
-  config = mkIf (cfg.enable) (let
+  config = lib.mkIf (cfg.enable) (let
     cfgFile = format.generate "odoo.cfg" cfg.settings;
   in {
-    services.nginx = mkIf (cfg.domain != null) {
+    services.nginx = lib.mkIf (cfg.domain != null) {
       upstreams = {
         odoo.servers = {
           "127.0.0.1:8069" = {};
@@ -98,7 +95,7 @@ in
       data_dir = "/var/lib/private/odoo/data";
       proxy_mode = cfg.domain != null;
     } // (lib.optionalAttrs (cfg.addons != []) {
-      addons_path = concatMapStringsSep "," escapeShellArg cfg.addons;
+      addons_path = lib.concatMapStringsSep "," lib.escapeShellArg cfg.addons;
     });
 
     users.users.odoo = {
@@ -137,7 +134,7 @@ in
           echo "pre-start: auto-init"
           INITIALIZED="${cfg.settings.options.data_dir}/.odoo.initialized"
           if [ ! -e "$INITIALIZED" ]; then
-            ${cfg.package}/bin/odoo  --init=INIT --database=odoo --db_user=odoo --stop-after-init ${concatStringsSep " " cfg.autoInitExtraFlags}
+            ${cfg.package}/bin/odoo  --init=INIT --database=odoo --db_user=odoo --stop-after-init ${lib.concatStringsSep " " cfg.autoInitExtraFlags}
             touch "$INITIALIZED"
           fi
           '')
