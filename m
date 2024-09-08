From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/automysqlbackup: change default port, fix tests
Date: Sun, 08 Sep 2024 21:09:45 +0000
Message-ID: <340600.patch.bc25d95833cd@nixpkgs.nixlore.dev>
In-Reply-To: <340600@nixpkgs.nixlore.dev>
References: <340600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340600/commits/bc25d95833cd3c0031b0f632efbaf753b45e4b0b
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change default mysql_dump_port to "" to fix tests, with default
'--port=3306' mysql command seem to try tcp connection
instead of using unix_socket auth
- change functions in ensurePermissions into optionalAttrs, to not apply
to mariadb before "10.6" as mariadb "10.5" fails to start with them
- change all occurences of "services.automysqlbackup.config" to
renamed option "services.automysqlbackup.settings"
---
 .../modules/services/backup/automysqlbackup.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
index cf3b6b8d13a4..350250890c60 100644
--- a/nixos/modules/services/backup/automysqlbackup.nix
+++ b/nixos/modules/services/backup/automysqlbackup.nix
@@ -2,8 +2,8 @@
 
 let
 
-  inherit (lib) concatMapStringsSep concatStringsSep isInt isList literalExpression;
-  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption mkRenamedOptionModule optional types;
+  inherit (lib) concatMapStringsSep concatStringsSep getName isInt isList literalExpression;
+  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption mkRenamedOptionModule optional optionalAttrs types versionAtLeast;
 
   cfg = config.services.automysqlbackup;
   pkg = pkgs.automysqlbackup;
@@ -21,7 +21,7 @@ let
     #version=${pkg.version}
     # DONT'T REMOVE THE PREVIOUS VERSION LINE!
     #
-    ${concatStringsSep "\n" (mapAttrsToList (name: value: "CONFIG_${name}=${toStr value}") cfg.config)}
+    ${concatStringsSep "\n" (mapAttrsToList (name: value: "CONFIG_${name}=${toStr value}") cfg.settings)}
   '';
 
 in
@@ -74,10 +74,11 @@ in
       }
     ];
 
-    services.automysqlbackup.config = mapAttrs (name: mkDefault) {
+    services.automysqlbackup.settings = mapAttrs (name: mkDefault) {
       mysql_dump_username = user;
       mysql_dump_host = "localhost";
       mysql_dump_socket = "/run/mysqld/mysqld.sock";
+      mysql_dump_port = "";
       backup_dir = "/var/backup/mysql";
       db_exclude = [ "information_schema" "performance_schema" ];
       mailcontent = "stdout";
@@ -111,14 +112,16 @@ in
     users.groups.${group} = { };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.config.backup_dir}' 0750 ${user} ${group} - -"
+      "d '${cfg.settings.backup_dir}' 0750 ${user} ${group} - -"
     ];
 
-    services.mysql.ensureUsers = optional (config.services.mysql.enable && cfg.config.mysql_dump_host == "localhost") {
+    services.mysql.ensureUsers = optional (config.services.mysql.enable && cfg.settings.mysql_dump_host == "localhost") {
       name = user;
       ensurePermissions = {
         "*.*" = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES, EVENT";
-
+      } // optionalAttrs (
+        getName config.services.mysql.package == getName pkgs.mariadb -> versionAtLeast config.services.mysql.package.version "10.6"
+      ) {
         # https://forums.mysql.com/read.php?10,668311,668315#msg-668315
         "function sys.extract_table_from_file_name" = "execute";
         "function sys.format_path" = "execute";
