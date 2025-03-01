From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/postfixadmin: refactor
Date: Sat, 01 Mar 2025 12:20:39 +0000
Message-ID: <386072.patch.075e043000c4@nixpkgs.nixlore.dev>
In-Reply-To: <386072@nixpkgs.nixlore.dev>
References: <386072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386072/commits/075e043000c455f329c0ae9de1bd8a4ca0fcb305
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2de264f2091a6e6d1a99336601c972df5f7d05e8)
---
 nixos/modules/services/mail/postfixadmin.nix | 78 ++++++++++----------
 1 file changed, 40 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
index 34c22b4f7b71..ba7c279d5386 100644
--- a/nixos/modules/services/mail/postfixadmin.nix
+++ b/nixos/modules/services/mail/postfixadmin.nix
@@ -8,6 +8,7 @@ let
   cfg = config.services.postfixadmin;
   fpm = config.services.phpfpm.pools.postfixadmin;
   localDB = cfg.database.host == "localhost";
+  pgsql = config.services.postgresql;
   user = if localDB then cfg.database.username else "nginx";
 in
 {
@@ -57,6 +58,7 @@ in
           If `database.host` is set to `localhost`, a unix user and group of the same name will be created as well.
         '';
       };
+
       host = lib.mkOption {
         type = lib.types.str;
         default = "localhost";
@@ -67,10 +69,12 @@ in
           permissions.
         '';
       };
+
       passwordFile = lib.mkOption {
         type = lib.types.path;
         description = "Password file for the postgresql connection. Must be readable by user `nginx`.";
       };
+
       dbname = lib.mkOption {
         type = lib.types.str;
         default = "postfixadmin";
@@ -139,54 +143,52 @@ in
         }
       ];
     };
+
     # The postgresql module doesn't currently support concepts like
     # objects owners and extensions; for now we tack on what's needed
     # here.
-    systemd.services.postfixadmin-postgres =
-      let
-        pgsql = config.services.postgresql;
-      in
-      lib.mkIf localDB {
-        after = [ "postgresql.service" ];
-        bindsTo = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-        path = [
-          pgsql.package
-          pkgs.util-linux
-        ];
-        script = ''
-          set -eu
-
-          PSQL() {
-              psql --port=${toString pgsql.port} "$@"
-          }
-
-          PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.dbname}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.database.dbname}" OWNER "${cfg.database.username}"'
-          current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.database.dbname}'")
-          if [[ "$current_owner" != "${cfg.database.username}" ]]; then
-              PSQL -tAc 'ALTER DATABASE "${cfg.database.dbname}" OWNER TO "${cfg.database.username}"'
-              if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}" ]]; then
-                  echo "Reassigning ownership of database ${cfg.database.dbname} to user ${cfg.database.username} failed on last boot. Failing..."
-                  exit 1
-              fi
-              touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
-              PSQL "${cfg.database.dbname}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.database.username}\""
-              rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
-          fi
-        '';
+    systemd.services.postfixadmin-postgres = lib.mkIf localDB {
+      after = [ "postgresql.service" ];
+      bindsTo = [ "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [
+        pgsql.package
+        pkgs.util-linux
+      ];
+      script = ''
+        set -eu
 
-        serviceConfig = {
-          User = pgsql.superUser;
-          Type = "oneshot";
-          RemainAfterExit = true;
-        };
+        PSQL() {
+            psql --port=${toString pgsql.port} "$@"
+        }
+
+        PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.dbname}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.database.dbname}" OWNER "${cfg.database.username}"'
+        current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.database.dbname}'")
+        if [[ "$current_owner" != "${cfg.database.username}" ]]; then
+            PSQL -tAc 'ALTER DATABASE "${cfg.database.dbname}" OWNER TO "${cfg.database.username}"'
+            if [[ -e "${pgsql.dataDir}/.reassigning_${cfg.database.dbname}" ]]; then
+                echo "Reassigning ownership of database ${cfg.database.dbname} to user ${cfg.database.username} failed on last boot. Failing..."
+                exit 1
+            fi
+            touch "${pgsql.dataDir}/.reassigning_${cfg.database.dbname}"
+            PSQL "${cfg.database.dbname}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.database.username}\""
+            rm "${pgsql.dataDir}/.reassigning_${cfg.database.dbname}"
+        fi
+      '';
+
+      serviceConfig = {
+        User = pgsql.superUser;
+        Type = "oneshot";
+        RemainAfterExit = true;
       };
+    };
 
     users.users.${user} = lib.mkIf localDB {
       group = user;
       isSystemUser = true;
       createHome = false;
     };
+
     users.groups.${user} = lib.mkIf localDB { };
 
     services.phpfpm.pools.postfixadmin = {
@@ -196,7 +198,7 @@ in
         error_log = 'stderr'
         log_errors = on
       '';
-      settings = lib.mapAttrs (name: lib.mkDefault) {
+      settings = lib.mapAttrs (_: lib.mkDefault) {
         "listen.owner" = "nginx";
         "listen.group" = "nginx";
         "listen.mode" = "0660";
