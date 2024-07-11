From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixos/piped: simplify postgres setup
Date: Thu, 11 Jul 2024 02:34:17 +0000
Message-ID: <326238.patch.84c439e8acb0@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/84c439e8acb08f35347ff6f11a765c365ebd196b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 48 ++++++-----------------
 1 file changed, 12 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 6f01a2411e00..2084a0844f67 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -74,8 +74,9 @@ in {
         };
 
         passwordFile = lib.mkOption {
-          type = lib.types.str;
+          type = lib.types.path;
           example = "/run/keys/db_password";
+          default = throw "You must specify a `passwordFile`.";
           description = ''
             Path to file containing the database password.
           '';
@@ -229,44 +230,19 @@ in {
 
       services.postgresql = lib.mkIf cfg.backend.database.createLocally {
         enable = true;
-        enableTCPIP = true;
-      };
-
-      systemd.services.pipedPostgreSQLInit = lib.mkIf cfg.backend.database.createLocally {
-        after = ["postgresql.service"];
-        before = ["piped-backend.service"];
-        bindsTo = ["postgresql.service"];
-        path = [config.services.postgresql.package];
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = "postgres";
-          Group = "postgres";
-          LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
-        };
-        script = ''
-          set -o errexit -o pipefail -o nounset -o errtrace
-          shopt -s inherit_errexit
-
-          create_role="$(mktemp)"
-          trap 'rm -f "$create_role"' EXIT
-
-          # Read the password from the credentials directory and
-          # escape any single quotes by adding additional single
-          # quotes after them, following the rules laid out here:
-          # https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS
-          db_password="$(<"$CREDENTIALS_DIRECTORY/databasePassword")"
-          db_password="''${db_password//\'/\'\'}"
-
-          echo "CREATE ROLE \"${cfg.backend.database.username}\" WITH LOGIN PASSWORD '$db_password' CREATEDB" > "$create_role"
-          psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='${cfg.backend.database.username}'" | grep -q 1 || psql -tA --file="$create_role"
-          psql -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.backend.database.database}'" | grep -q 1 || psql -tAc 'CREATE DATABASE "${cfg.backend.database.database}" OWNER "${cfg.backend.database.username}"'
-        '';
+        enableTCPIP = true; # Java can't talk postgres via UNIX sockets, wut?
+        ensureDatabases = [ "piped-backend" ];
+        ensureUsers = [
+          {
+            name = "piped-backend";
+            ensureDBOwnership = true;
+            inherit (cfg.backend.database) passwordFile;
+          }
+        ];
       };
 
       systemd.services.piped-backend = let
-        databaseServices = lib.optionals cfg.backend.database.createLocally [
-          "pipedPostgreSQLInit.service"
+        databaseServices = lib.mkIf cfg.backend.database.createLocally [
           "postgresql.service"
         ];
       in {
