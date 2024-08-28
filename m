From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users.mysql: remove `with lib;`
Date: Wed, 28 Aug 2024 22:28:21 +0000
Message-ID: <338043.patch.15b6c50fa91a@nixpkgs.nixlore.dev>
In-Reply-To: <338043@nixpkgs.nixlore.dev>
References: <338043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338043/commits/15b6c50fa91a0a0cc8d681e43a1c577853e1940a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/mysql.nix | 195 ++++++++++++++++-----------------
 1 file changed, 96 insertions(+), 99 deletions(-)

diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
index e1f9e223cc59..6b82603aa455 100644
--- a/nixos/modules/config/mysql.nix
+++ b/nixos/modules/config/mysql.nix
@@ -1,47 +1,44 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 let
   cfg = config.users.mysql;
 in
 {
-  meta.maintainers = [ maintainers.netali ];
+  meta.maintainers = [ lib.maintainers.netali ];
 
   options = {
     users.mysql = {
-      enable = mkEnableOption "authentication against a MySQL/MariaDB database";
-      host = mkOption {
-        type = types.str;
+      enable = lib.mkEnableOption "authentication against a MySQL/MariaDB database";
+      host = lib.mkOption {
+        type = lib.types.str;
         example = "localhost";
         description = "The hostname of the MySQL/MariaDB server";
       };
-      database = mkOption {
-        type = types.str;
+      database = lib.mkOption {
+        type = lib.types.str;
         example = "auth";
         description = "The name of the database containing the users";
       };
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         example = "nss-user";
         description = "The username to use when connecting to the database";
       };
-      passwordFile = mkOption {
-        type = types.path;
+      passwordFile = lib.mkOption {
+        type = lib.types.path;
         example = "/run/secrets/mysql-auth-db-passwd";
         description = "The path to the file containing the password for the user";
       };
-      pam = mkOption {
+      pam = lib.mkOption {
         description = "Settings for `pam_mysql`";
-        type = types.submodule {
+        type = lib.types.submodule {
           options = {
-            table = mkOption {
-              type = types.str;
+            table = lib.mkOption {
+              type = lib.types.str;
               example = "users";
               description = "The name of table that maps unique login names to the passwords.";
             };
-            updateTable = mkOption {
-              type = types.nullOr types.str;
+            updateTable = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               example = "users_updates";
               description = ''
@@ -49,18 +46,18 @@ in
                 of the `table` option will be used instead.
               '';
             };
-            userColumn = mkOption {
-              type = types.str;
+            userColumn = lib.mkOption {
+              type = lib.types.str;
               example = "username";
               description = "The name of the column that contains a unix login name.";
             };
-            passwordColumn = mkOption {
-              type = types.str;
+            passwordColumn = lib.mkOption {
+              type = lib.types.str;
               example = "password";
               description = "The name of the column that contains a (encrypted) password string.";
             };
-            statusColumn = mkOption {
-              type = types.nullOr types.str;
+            statusColumn = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               example = "status";
               description = ''
@@ -79,9 +76,9 @@ in
                    This ends up requiring that the user enter a new password.
               '';
             };
-            passwordCrypt = mkOption {
+            passwordCrypt = lib.mkOption {
               example = "2";
-              type = types.enum [
+              type = lib.types.enum [
                 "0" "plain"
                 "1" "Y"
                 "2" "mysql"
@@ -121,28 +118,28 @@ in
                   Use sha256 hashed passwords.
               '';
             };
-            cryptDefault = mkOption {
-              type = types.nullOr (types.enum [ "md5" "sha256" "sha512" "blowfish" ]);
+            cryptDefault = lib.mkOption {
+              type = lib.types.nullOr (lib.types.enum [ "md5" "sha256" "sha512" "blowfish" ]);
               default = null;
               example = "blowfish";
               description = "The default encryption method to use for `passwordCrypt = 1`.";
             };
-            where = mkOption {
-              type = types.nullOr types.str;
+            where = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
               example = "host.name='web' AND user.active=1";
               description = "Additional criteria for the query.";
             };
-            verbose = mkOption {
-              type = types.bool;
+            verbose = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               description = ''
                 If enabled, produces logs with detailed messages that describes what
                 `pam_mysql` is doing. May be useful for debugging.
               '';
             };
-            disconnectEveryOperation = mkOption {
-              type = types.bool;
+            disconnectEveryOperation = lib.mkOption {
+              type = lib.types.bool;
               default = false;
               description = ''
                 By default, `pam_mysql` keeps the connection to the MySQL
@@ -152,34 +149,34 @@ in
               '';
             };
             logging = {
-              enable = mkOption {
-                type = types.bool;
+              enable = lib.mkOption {
+                type = lib.types.bool;
                 default = false;
                 description = "Enables logging of authentication attempts in the MySQL database.";
               };
-              table = mkOption {
-                type = types.str;
+              table = lib.mkOption {
+                type = lib.types.str;
                 example = "logs";
                 description = "The name of the table to which logs are written.";
               };
-              msgColumn = mkOption {
-                type = types.str;
+              msgColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "msg";
                 description = ''
                   The name of the column in the log table to which the description
                   of the performed operation is stored.
                 '';
               };
-              userColumn = mkOption {
-                type = types.str;
+              userColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "user";
                 description = ''
                   The name of the column in the log table to which the name of the
                   user being authenticated is stored.
                 '';
               };
-              pidColumn = mkOption {
-                type = types.str;
+              pidColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "pid";
                 description = ''
                   The name of the column in the log table to which the pid of the
@@ -187,16 +184,16 @@ in
                   service is stored.
                 '';
               };
-              hostColumn = mkOption {
-                type = types.str;
+              hostColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "host";
                 description = ''
                   The name of the column in the log table to which the name of the user
                   being authenticated is stored.
                 '';
               };
-              rHostColumn = mkOption {
-                type = types.str;
+              rHostColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "rhost";
                 description = ''
                   The name of the column in the log table to which the name of the remote
@@ -204,8 +201,8 @@ in
                   set by the PAM-aware application with `pam_set_item(PAM_RHOST)`.
                 '';
               };
-              timeColumn = mkOption {
-                type = types.str;
+              timeColumn = lib.mkOption {
+                type = lib.types.str;
                 example = "timestamp";
                 description = ''
                   The name of the column in the log table to which the timestamp of the
@@ -216,19 +213,19 @@ in
           };
         };
       };
-      nss = mkOption {
+      nss = lib.mkOption {
         description = ''
           Settings for `libnss-mysql`.
 
           All examples are from the [minimal example](https://github.com/saknopper/libnss-mysql/tree/master/sample/minimal)
           of `libnss-mysql`, but they are modified with NixOS paths for bash.
         '';
-        type = types.submodule {
+        type = lib.types.submodule {
           options = {
-            getpwnam = mkOption {
-              type = types.nullOr types.str;
+            getpwnam = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username,'x',uid,'5000','MySQL User', CONCAT('/home/',username),'/run/sw/current-system/bin/bash' \
                 FROM users \
                 WHERE username='%1$s' \
@@ -239,10 +236,10 @@ in
                 syscall.
               '';
             };
-            getpwuid = mkOption {
-              type = types.nullOr types.str;
+            getpwuid = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username,'x',uid,'5000','MySQL User', CONCAT('/home/',username),'/run/sw/current-system/bin/bash' \
                 FROM users \
                 WHERE uid='%1$u' \
@@ -253,10 +250,10 @@ in
                 syscall.
               '';
             };
-            getspnam = mkOption {
-              type = types.nullOr types.str;
+            getspnam = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username,password,'1','0','99999','0','0','-1','0' \
                 FROM users \
                 WHERE username='%1$s' \
@@ -267,10 +264,10 @@ in
                 syscall.
               '';
             };
-            getpwent = mkOption {
-              type = types.nullOr types.str;
+            getpwent = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username,'x',uid,'5000','MySQL User', CONCAT('/home/',username),'/run/sw/current-system/bin/bash' FROM users
               '';
               description = ''
@@ -278,10 +275,10 @@ in
                 syscall.
               '';
             };
-            getspent = mkOption {
-              type = types.nullOr types.str;
+            getspent = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username,password,'1','0','99999','0','0','-1','0' FROM users
               '';
               description = ''
@@ -289,10 +286,10 @@ in
                 syscall.
               '';
             };
-            getgrnam = mkOption {
-              type = types.nullOr types.str;
+            getgrnam = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT name,password,gid FROM groups WHERE name='%1$s' LIMIT 1
               '';
               description = ''
@@ -300,10 +297,10 @@ in
                 syscall.
               '';
             };
-            getgrgid = mkOption {
-              type = types.nullOr types.str;
+            getgrgid = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT name,password,gid FROM groups WHERE gid='%1$u' LIMIT 1
               '';
               description = ''
@@ -311,10 +308,10 @@ in
                 syscall.
               '';
             };
-            getgrent = mkOption {
-              type = types.nullOr types.str;
+            getgrent = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT name,password,gid FROM groups
               '';
               description = ''
@@ -322,10 +319,10 @@ in
                 syscall.
               '';
             };
-            memsbygid = mkOption {
-              type = types.nullOr types.str;
+            memsbygid = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT username FROM grouplist WHERE gid='%1$u'
               '';
               description = ''
@@ -333,10 +330,10 @@ in
                 syscall.
               '';
             };
-            gidsbymem = mkOption {
-              type = types.nullOr types.str;
+            gidsbymem = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
               default = null;
-              example = literalExpression ''
+              example = lib.literalExpression ''
                 SELECT gid FROM grouplist WHERE username='%1$s'
               '';
               description = ''
@@ -350,7 +347,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     system.nssModules = [ pkgs.libnss-mysql ];
     system.nssDatabases.shadow = [ "mysql" ];
     system.nssDatabases.group = [ "mysql" ];
@@ -371,15 +368,15 @@ in
         users.password_crypt=${cfg.pam.passwordCrypt}
         users.disconnect_every_operation=${if cfg.pam.disconnectEveryOperation then "1" else "0"}
         verbose=${if cfg.pam.verbose then "1" else "0"}
-      '' + optionalString (cfg.pam.cryptDefault != null) ''
+      '' + lib.optionalString (cfg.pam.cryptDefault != null) ''
         users.use_${cfg.pam.cryptDefault}=1
-      '' + optionalString (cfg.pam.where != null) ''
+      '' + lib.optionalString (cfg.pam.where != null) ''
         users.where_clause=${cfg.pam.where}
-      '' + optionalString (cfg.pam.statusColumn != null) ''
+      '' + lib.optionalString (cfg.pam.statusColumn != null) ''
         users.status_column=${cfg.pam.statusColumn}
-      '' + optionalString (cfg.pam.updateTable != null) ''
+      '' + lib.optionalString (cfg.pam.updateTable != null) ''
         users.update_table=${cfg.pam.updateTable}
-      '' + optionalString cfg.pam.logging.enable ''
+      '' + lib.optionalString cfg.pam.logging.enable ''
         log.enabled=true
         log.table=${cfg.pam.logging.table}
         log.message_column=${cfg.pam.logging.msgColumn}
@@ -395,25 +392,25 @@ in
       mode = "0600";
       user = config.services.nscd.user;
       group = config.services.nscd.group;
-      text = optionalString (cfg.nss.getpwnam != null) ''
+      text = lib.optionalString (cfg.nss.getpwnam != null) ''
         getpwnam ${cfg.nss.getpwnam}
-      '' + optionalString (cfg.nss.getpwuid != null) ''
+      '' + lib.optionalString (cfg.nss.getpwuid != null) ''
         getpwuid ${cfg.nss.getpwuid}
-      '' + optionalString (cfg.nss.getspnam != null) ''
+      '' + lib.optionalString (cfg.nss.getspnam != null) ''
         getspnam ${cfg.nss.getspnam}
-      '' + optionalString (cfg.nss.getpwent != null) ''
+      '' + lib.optionalString (cfg.nss.getpwent != null) ''
         getpwent ${cfg.nss.getpwent}
-      '' + optionalString (cfg.nss.getspent != null) ''
+      '' + lib.optionalString (cfg.nss.getspent != null) ''
         getspent ${cfg.nss.getspent}
-      '' + optionalString (cfg.nss.getgrnam != null) ''
+      '' + lib.optionalString (cfg.nss.getgrnam != null) ''
         getgrnam ${cfg.nss.getgrnam}
-      '' + optionalString (cfg.nss.getgrgid != null) ''
+      '' + lib.optionalString (cfg.nss.getgrgid != null) ''
         getgrgid ${cfg.nss.getgrgid}
-      '' + optionalString (cfg.nss.getgrent != null) ''
+      '' + lib.optionalString (cfg.nss.getgrent != null) ''
         getgrent ${cfg.nss.getgrent}
-      '' + optionalString (cfg.nss.memsbygid != null) ''
+      '' + lib.optionalString (cfg.nss.memsbygid != null) ''
         memsbygid ${cfg.nss.memsbygid}
-      '' + optionalString (cfg.nss.gidsbymem != null) ''
+      '' + lib.optionalString (cfg.nss.gidsbymem != null) ''
         gidsbymem ${cfg.nss.gidsbymem}
       '' + ''
         host ${cfg.host}
