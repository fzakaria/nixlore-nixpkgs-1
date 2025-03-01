From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/postfixadmin: format with nixfmt-rfc-style
Date: Sat, 01 Mar 2025 12:20:38 +0000
Message-ID: <386072.patch.b51bafc17051@nixpkgs.nixlore.dev>
In-Reply-To: <386072@nixpkgs.nixlore.dev>
References: <386072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386072/commits/b51bafc1705140ee54393f54ec5edb2173c963ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c0c3fa6a7883e53d80e257e300116c0a5d478ef5)
---
 nixos/modules/services/mail/postfixadmin.nix | 91 +++++++++++---------
 1 file changed, 52 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
index 7523fa4930ab..34c22b4f7b71 100644
--- a/nixos/modules/services/mail/postfixadmin.nix
+++ b/nixos/modules/services/mail/postfixadmin.nix
@@ -1,4 +1,9 @@
-{ lib, config, pkgs, ... }:
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
 let
   cfg = config.services.postfixadmin;
   fpm = config.services.phpfpm.pools.postfixadmin;
@@ -89,7 +94,9 @@ in
       $CONF['database_type'] = 'pgsql';
       $CONF['database_host'] = ${if localDB then "null" else "'${cfg.database.host}'"};
       ${lib.optionalString localDB "$CONF['database_user'] = '${cfg.database.username}';"}
-      $CONF['database_password'] = ${if localDB then "'dummy'" else "file_get_contents('${cfg.database.passwordFile}')"};
+      $CONF['database_password'] = ${
+        if localDB then "'dummy'" else "file_get_contents('${cfg.database.passwordFile}')"
+      };
       $CONF['database_name'] = '${cfg.database.dbname}';
       $CONF['configured'] = true;
 
@@ -126,55 +133,61 @@ in
 
     services.postgresql = lib.mkIf localDB {
       enable = true;
-      ensureUsers = [ {
-        name = cfg.database.username;
-      } ];
+      ensureUsers = [
+        {
+          name = cfg.database.username;
+        }
+      ];
     };
     # The postgresql module doesn't currently support concepts like
     # objects owners and extensions; for now we tack on what's needed
     # here.
-    systemd.services.postfixadmin-postgres = let pgsql = config.services.postgresql; in lib.mkIf localDB {
-      after = [ "postgresql.service" ];
-      bindsTo = [ "postgresql.service" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [
-        pgsql.package
-        pkgs.util-linux
-      ];
-      script = ''
-        set -eu
-
-        PSQL() {
-            psql --port=${toString pgsql.port} "$@"
-        }
-
-        PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.dbname}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.database.dbname}" OWNER "${cfg.database.username}"'
-        current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.database.dbname}'")
-        if [[ "$current_owner" != "${cfg.database.username}" ]]; then
-            PSQL -tAc 'ALTER DATABASE "${cfg.database.dbname}" OWNER TO "${cfg.database.username}"'
-            if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}" ]]; then
-                echo "Reassigning ownership of database ${cfg.database.dbname} to user ${cfg.database.username} failed on last boot. Failing..."
-                exit 1
-            fi
-            touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
-            PSQL "${cfg.database.dbname}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.database.username}\""
-            rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
-        fi
-      '';
+    systemd.services.postfixadmin-postgres =
+      let
+        pgsql = config.services.postgresql;
+      in
+      lib.mkIf localDB {
+        after = [ "postgresql.service" ];
+        bindsTo = [ "postgresql.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [
+          pgsql.package
+          pkgs.util-linux
+        ];
+        script = ''
+          set -eu
+
+          PSQL() {
+              psql --port=${toString pgsql.port} "$@"
+          }
+
+          PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.database.dbname}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.database.dbname}" OWNER "${cfg.database.username}"'
+          current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.database.dbname}'")
+          if [[ "$current_owner" != "${cfg.database.username}" ]]; then
+              PSQL -tAc 'ALTER DATABASE "${cfg.database.dbname}" OWNER TO "${cfg.database.username}"'
+              if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}" ]]; then
+                  echo "Reassigning ownership of database ${cfg.database.dbname} to user ${cfg.database.username} failed on last boot. Failing..."
+                  exit 1
+              fi
+              touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
+              PSQL "${cfg.database.dbname}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.database.username}\""
+              rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.database.dbname}"
+          fi
+        '';
 
-      serviceConfig = {
-        User = pgsql.superUser;
-        Type = "oneshot";
-        RemainAfterExit = true;
+        serviceConfig = {
+          User = pgsql.superUser;
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
       };
-    };
 
     users.users.${user} = lib.mkIf localDB {
       group = user;
       isSystemUser = true;
       createHome = false;
     };
-    users.groups.${user} = lib.mkIf localDB {};
+    users.groups.${user} = lib.mkIf localDB { };
 
     services.phpfpm.pools.postfixadmin = {
       user = user;
