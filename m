From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/firefly-iii: Changes to clear cache more consistently upon updates and other minor updates to align with new RFC formatter.
Date: Sun, 01 Dec 2024 08:00:07 +0000
Message-ID: <360700.patch.d465dba95c8b@nixpkgs.nixlore.dev>
In-Reply-To: <360700@nixpkgs.nixlore.dev>
References: <360700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360700/commits/d465dba95c8ba4d077477bfeaa42fd9fe9723323
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c7f7224aa3e28e5a32db1bc2aecac8877ea86ca)
---
 .../modules/services/web-apps/firefly-iii.nix | 279 ++++++++++--------
 1 file changed, 158 insertions(+), 121 deletions(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index 338f04909320..bc1fcdfc9c0f 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -1,12 +1,11 @@
-{ pkgs, config, lib, ... }:
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
 
 let
-  inherit (lib) optionalString mkDefault mkIf mkOption mkEnableOption literalExpression;
-  inherit (lib.types) nullOr attrsOf oneOf str int bool path package enum submodule;
-  inherit (lib.strings) concatLines removePrefix toShellVars removeSuffix hasSuffix;
-  inherit (lib.attrsets) mapAttrsToList attrValues genAttrs filterAttrs mapAttrs' nameValuePair;
-  inherit (builtins) isInt isString toString typeOf;
-
   cfg = config.services.firefly-iii;
 
   user = cfg.user;
@@ -17,23 +16,22 @@ let
 
   artisan = "${cfg.package}/artisan";
 
-  env-file-values = mapAttrs' (n: v: nameValuePair (removeSuffix "_FILE" n) v)
-    (filterAttrs (n: v: hasSuffix "_FILE" n) cfg.settings);
-  env-nonfile-values = filterAttrs (n: v: ! hasSuffix "_FILE" n) cfg.settings;
+  env-file-values = lib.attrsets.mapAttrs' (
+    n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
+  ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
+  env-nonfile-values = lib.attrsets.filterAttrs (n: v: !lib.strings.hasSuffix "_FILE" n) cfg.settings;
 
-  fileenv-func = ''
+  firefly-iii-maintenance = pkgs.writeShellScript "firefly-iii-maintenance.sh" ''
     set -a
-    ${toShellVars env-nonfile-values}
-    ${concatLines (mapAttrsToList (n: v: "${n}=\"$(< ${v})\"") env-file-values)}
+    ${lib.strings.toShellVars env-nonfile-values}
+    ${lib.strings.concatLines (
+      lib.attrsets.mapAttrsToList (n: v: "${n}=\"$(< ${v})\"") env-file-values
+    )}
     set +a
-  '';
-
-  firefly-iii-maintenance = pkgs.writeShellScript "firefly-iii-maintenance.sh" ''
-    ${fileenv-func}
-
-    ${optionalString (cfg.settings.DB_CONNECTION == "sqlite")
-      "touch ${cfg.dataDir}/storage/database/database.sqlite"}
-    ${artisan} cache:clear
+    ${lib.optionalString (
+      cfg.settings.DB_CONNECTION == "sqlite"
+    ) "touch ${cfg.dataDir}/storage/database/database.sqlite"}
+    rm ${cfg.dataDir}/cache/*.php
     ${artisan} package:discover
     ${artisan} firefly-iii:upgrade-database
     ${artisan} firefly-iii:laravel-passport-keys
@@ -47,7 +45,7 @@ let
     User = user;
     Group = group;
     StateDirectory = "firefly-iii";
-    ReadWritePaths = [cfg.dataDir];
+    ReadWritePaths = [ cfg.dataDir ];
     WorkingDirectory = cfg.package;
     PrivateTmp = true;
     PrivateDevices = true;
@@ -79,20 +77,21 @@ let
     PrivateUsers = true;
   };
 
-in {
+in
+{
 
   options.services.firefly-iii = {
 
-    enable = mkEnableOption "Firefly III: A free and open source personal finance manager";
+    enable = lib.mkEnableOption "Firefly III: A free and open source personal finance manager";
 
-    user = mkOption {
-      type = str;
+    user = lib.mkOption {
+      type = lib.types.str;
       default = defaultUser;
       description = "User account under which firefly-iii runs.";
     };
 
-    group = mkOption {
-      type = str;
+    group = lib.mkOption {
+      type = lib.types.str;
       default = if cfg.enableNginx then "nginx" else defaultGroup;
       defaultText = "If `services.firefly-iii.enableNginx` is true then `nginx` else ${defaultGroup}";
       description = ''
@@ -101,31 +100,26 @@ in {
       '';
     };
 
-    dataDir = mkOption {
-      type = path;
+    dataDir = lib.mkOption {
+      type = lib.types.path;
       default = "/var/lib/firefly-iii";
       description = ''
         The place where firefly-iii stores its state.
       '';
     };
 
-    package = mkOption {
-      type = package;
-      default = pkgs.firefly-iii;
-      defaultText = literalExpression "pkgs.firefly-iii";
-      description = ''
-        The firefly-iii package served by php-fpm and the webserver of choice.
-        This option can be used to point the webserver to the correct root. It
-        may also be used to set the package to a different version, say a
-        development version.
-      '';
-      apply = firefly-iii : firefly-iii.override (prev: {
-        dataDir = cfg.dataDir;
-      });
-    };
+    package =
+      lib.mkPackageOption pkgs "firefly-iii" { }
+      // lib.mkOption {
+        apply =
+          firefly-iii:
+          firefly-iii.override (prev: {
+            dataDir = cfg.dataDir;
+          });
+      };
 
-    enableNginx = mkOption {
-      type = bool;
+    enableNginx = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         Whether to enable nginx or not. If enabled, an nginx virtual host will
@@ -135,8 +129,8 @@ in {
       '';
     };
 
-    virtualHost = mkOption {
-      type = str;
+    virtualHost = lib.mkOption {
+      type = lib.types.str;
       default = "localhost";
       description = ''
         The hostname at which you wish firefly-iii to be served. If you have
@@ -145,24 +139,33 @@ in {
       '';
     };
 
-    poolConfig = mkOption {
-      type = attrsOf (oneOf [ str int bool ]);
-      default = {
-        "pm" = "dynamic";
-        "pm.max_children" = 32;
-        "pm.start_servers" = 2;
-        "pm.min_spare_servers" = 2;
-        "pm.max_spare_servers" = 4;
-        "pm.max_requests" = 500;
-      };
+    poolConfig = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+          lib.types.bool
+        ]
+      );
+      default = { };
+      defaultText = ''
+        {
+          "pm" = "dynamic";
+          "pm.max_children" = 32;
+          "pm.start_servers" = 2;
+          "pm.min_spare_servers" = 2;
+          "pm.max_spare_servers" = 4;
+          "pm.max_requests" = 500;
+        }
+      '';
       description = ''
         Options for the Firefly III PHP pool. See the documentation on <literal>php-fpm.conf</literal>
         for details on configuration directives.
       '';
     };
 
-    settings = mkOption {
-      default = {};
+    settings = lib.mkOption {
+      default = { };
       description = ''
         Options for firefly-iii configuration. Refer to
         <https://github.com/firefly-iii/firefly-iii/blob/main/.env.example> for
@@ -172,7 +175,7 @@ in {
         APP_URL will be the same as `services.firefly-iii.virtualHost` if the
         former is unset in `services.firefly-iii.settings`.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         {
           APP_ENV = "production";
           APP_KEY_FILE = "/var/secrets/firefly-iii-app-key.txt";
@@ -185,11 +188,21 @@ in {
           DB_PASSWORD_FILE = "/var/secrets/firefly-iii-mysql-password.txt;
         }
       '';
-      type = submodule {
-        freeformType = attrsOf (oneOf [str int bool]);
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.oneOf [
+            lib.types.str
+            lib.types.int
+            lib.types.bool
+          ]
+        );
         options = {
-          DB_CONNECTION = mkOption {
-            type = enum [ "sqlite" "pgsql" "mysql" ];
+          DB_CONNECTION = lib.mkOption {
+            type = lib.types.enum [
+              "sqlite"
+              "pgsql"
+              "mysql"
+            ];
             default = "sqlite";
             example = "pgsql";
             description = ''
@@ -197,8 +210,12 @@ in {
               "mysql" or "pgsql".
             '';
           };
-          APP_ENV = mkOption {
-            type = enum [ "local" "production" "testing" ];
+          APP_ENV = lib.mkOption {
+            type = lib.types.enum [
+              "local"
+              "production"
+              "testing"
+            ];
             default = "local";
             example = "production";
             description = ''
@@ -206,11 +223,15 @@ in {
               Possible values are "local", "production" and "testing"
             '';
           };
-          DB_PORT = mkOption {
-            type = nullOr int;
-            default = if cfg.settings.DB_CONNECTION == "pgsql" then 5432
-                      else if cfg.settings.DB_CONNECTION == "mysql" then 3306
-                      else null;
+          DB_PORT = lib.mkOption {
+            type = lib.types.nullOr lib.types.int;
+            default =
+              if cfg.settings.DB_CONNECTION == "pgsql" then
+                5432
+              else if cfg.settings.DB_CONNECTION == "mysql" then
+                3306
+              else
+                null;
             defaultText = ''
               `null` if DB_CONNECTION is "sqlite", `3306` if "mysql", `5432` if "pgsql"
             '';
@@ -219,10 +240,9 @@ in {
               this value to be filled.
             '';
           };
-          DB_HOST = mkOption {
-            type = str;
-            default = if cfg.settings.DB_CONNECTION == "pgsql" then "/run/postgresql"
-                      else "localhost";
+          DB_HOST = lib.mkOption {
+            type = lib.types.str;
+            default = if cfg.settings.DB_CONNECTION == "pgsql" then "/run/postgresql" else "localhost";
             defaultText = ''
               "localhost" if DB_CONNECTION is "sqlite" or "mysql", "/run/postgresql" if "pgsql".
             '';
@@ -234,18 +254,21 @@ in {
               This option does not affect "sqlite".
             '';
           };
-          APP_KEY_FILE = mkOption {
-            type = path;
+          APP_KEY_FILE = lib.mkOption {
+            type = lib.types.path;
             description = ''
               The path to your appkey. The file should contain a 32 character
               random app key. This may be set using `echo "base64:$(head -c 32
               /dev/urandom | base64)" > /path/to/key-file`.
             '';
           };
-          APP_URL = mkOption {
-            type = str;
-            default = if cfg.virtualHost == "localhost" then "http://${cfg.virtualHost}"
-                      else "https://${cfg.virtualHost}";
+          APP_URL = lib.mkOption {
+            type = lib.types.str;
+            default =
+              if cfg.virtualHost == "localhost" then
+                "http://${cfg.virtualHost}"
+              else
+                "https://${cfg.virtualHost}";
             defaultText = ''
               http(s)://''${config.services.firefly-iii.virtualHost}
             '';
@@ -261,7 +284,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.phpfpm.pools.firefly-iii = {
       inherit user group;
@@ -270,15 +293,23 @@ in {
         log_errors = on
       '';
       settings = {
-        "listen.mode" = "0660";
-        "listen.owner" = user;
-        "listen.group" = group;
-        "clear_env" = "no";
+        "listen.mode" = lib.mkDefault "0660";
+        "listen.owner" = lib.mkDefault user;
+        "listen.group" = lib.mkDefault group;
+        "pm" = lib.mkDefault "dynamic";
+        "pm.max_children" = lib.mkDefault 32;
+        "pm.start_servers" = lib.mkDefault 2;
+        "pm.min_spare_servers" = lib.mkDefault 2;
+        "pm.max_spare_servers" = lib.mkDefault 4;
+        "pm.max_requests" = lib.mkDefault 500;
       } // cfg.poolConfig;
     };
 
     systemd.services.firefly-iii-setup = {
-      after = [ "postgresql.service" "mysql.service" ];
+      after = [
+        "postgresql.service"
+        "mysql.service"
+      ];
       requiredBy = [ "phpfpm-firefly-iii.service" ];
       before = [ "phpfpm-firefly-iii.service" ];
       serviceConfig = {
@@ -290,7 +321,11 @@ in {
     };
 
     systemd.services.firefly-iii-cron = {
-      after = [ "firefly-iii-setup.service" "postgresql.service" "mysql.service" ];
+      after = [
+        "firefly-iii-setup.service"
+        "postgresql.service"
+        "mysql.service"
+      ];
       wants = [ "firefly-iii-setup.service" ];
       description = "Daily Firefly III cron job";
       serviceConfig = {
@@ -309,11 +344,11 @@ in {
       restartTriggers = [ cfg.package ];
     };
 
-    services.nginx = mkIf cfg.enableNginx {
+    services.nginx = lib.mkIf cfg.enableNginx {
       enable = true;
-      recommendedTlsSettings = mkDefault true;
-      recommendedOptimisation = mkDefault true;
-      recommendedGzipSettings = mkDefault true;
+      recommendedTlsSettings = lib.mkDefault true;
+      recommendedOptimisation = lib.mkDefault true;
+      recommendedGzipSettings = lib.mkDefault true;
       virtualHosts.${cfg.virtualHost} = {
         root = "${cfg.package}/public";
         locations = {
@@ -336,34 +371,38 @@ in {
       };
     };
 
-    systemd.tmpfiles.settings."10-firefly-iii" = genAttrs [
-      "${cfg.dataDir}/storage"
-      "${cfg.dataDir}/storage/app"
-      "${cfg.dataDir}/storage/database"
-      "${cfg.dataDir}/storage/export"
-      "${cfg.dataDir}/storage/framework"
-      "${cfg.dataDir}/storage/framework/cache"
-      "${cfg.dataDir}/storage/framework/sessions"
-      "${cfg.dataDir}/storage/framework/views"
-      "${cfg.dataDir}/storage/logs"
-      "${cfg.dataDir}/storage/upload"
-      "${cfg.dataDir}/cache"
-    ] (n: {
-      d = {
-        group = group;
-        mode = "0700";
-        user = user;
-      };
-    }) // {
-      "${cfg.dataDir}".d = {
-        group = group;
-        mode = "0710";
-        user = user;
+    systemd.tmpfiles.settings."10-firefly-iii" =
+      lib.attrsets.genAttrs
+        [
+          "${cfg.dataDir}/storage"
+          "${cfg.dataDir}/storage/app"
+          "${cfg.dataDir}/storage/database"
+          "${cfg.dataDir}/storage/export"
+          "${cfg.dataDir}/storage/framework"
+          "${cfg.dataDir}/storage/framework/cache"
+          "${cfg.dataDir}/storage/framework/sessions"
+          "${cfg.dataDir}/storage/framework/views"
+          "${cfg.dataDir}/storage/logs"
+          "${cfg.dataDir}/storage/upload"
+          "${cfg.dataDir}/cache"
+        ]
+        (n: {
+          d = {
+            group = group;
+            mode = "0700";
+            user = user;
+          };
+        })
+      // {
+        "${cfg.dataDir}".d = {
+          group = group;
+          mode = "0710";
+          user = user;
+        };
       };
-    };
 
     users = {
-      users = mkIf (user == defaultUser) {
+      users = lib.mkIf (user == defaultUser) {
         ${defaultUser} = {
           description = "Firefly-iii service user";
           inherit group;
@@ -371,9 +410,7 @@ in {
           home = cfg.dataDir;
         };
       };
-      groups = mkIf (group == defaultGroup) {
-        ${defaultGroup} = {};
-      };
+      groups = lib.mkIf (group == defaultGroup) { ${defaultGroup} = { }; };
     };
   };
 }
