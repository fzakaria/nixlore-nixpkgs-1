From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Thu, 11 Jul 2024 12:52:01 +0000
Message-ID: <326306.patch.e2a04311a285@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306/commits/e2a04311a285713697a3a9c18dba5b2f9dac5f71
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously you had to roll your own systemd service that runs some SQL and risk
inadvertently exposing your password to the Nix store by doing it wrong.

This provides a standard method to set up user passwords via password files
which can safely be deployed via secrets management solutions for those who care
about security or alternatively also simply generated for those who don't.

Adapted from https://discourse.nixos.org/t/assign-password-to-postgres-user-declaratively/9726/3

Co-authored-by: Giovanni d'Amelio <gio@damelio.net>
---
 .../modules/services/databases/postgresql.nix | 27 +++++++++++++++++++
 nixos/tests/postgresql.nix                    | 17 ++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 8a9d8c210b34..a383a757bcf6 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -189,6 +189,19 @@ in
               '';
             };
 
+            passwordFile = mkOption {
+              type = with lib.types; nullOr path;
+              example = "/run/keys/db_user_pw";
+              default = null;
+              description = ''
+                The path to a file containing a password that is to be set as the user's PASSWORD field.
+
+                A path must be given because Nix strings would be exposed in Nix store through the .drv files.
+
+                Note that the contents of this file are stripped of newlines and that surrounding whitespace is trimmed.
+              '';
+            };
+
             ensureClauses = mkOption {
               description = ''
                 An attrset of clauses to grant to the user. Under the hood this uses the
@@ -586,6 +599,19 @@ in
                     user.ensureDBOwnership
                     ''$PSQL -tAc 'ALTER DATABASE "${user.name}" OWNER TO "${user.name}";' '';
 
+                  setPW =
+                    pkgs.writeText
+                    "set-pw.sql"
+                    # You can't use prepared statements for ALTER ROLE, we must wrap it in a procedure
+                    ''
+                      DO $$
+                      DECLARE password TEXT;
+                      BEGIN
+                        password := trim(both from replace(pg_read_file('${user.passwordFile}'), E'\n', '''));
+                        EXECUTE 'ALTER ROLE "${user.name}" WITH PASSWORD' || quote_literal(password);
+                      END $$;
+                    '';
+
                   filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
 
                   clauseSqlStatements = attrValues (mapAttrs (n: v: if v then n else "no${n}") filteredClauses);
@@ -593,6 +619,7 @@ in
                   userClauses = ''$PSQL -tAc 'ALTER ROLE "${user.name}" ${concatStringsSep " " clauseSqlStatements}' '';
                 in ''
                   $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
+                  ${lib.optionalString (user.passwordFile != null) "$PSQL -tAf ${setPW}"}
                   ${userClauses}
 
                   ${dbOwnershipStmt}
diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
index c0dd24cf6ad2..1aff4b76d2a4 100644
--- a/nixos/tests/postgresql.nix
+++ b/nixos/tests/postgresql.nix
@@ -32,6 +32,15 @@ let
         services.postgresql = {
           enable = true;
           package = postgresql-package;
+          enableTCPIP = true;
+          ensureDatabases = [ "pw-user" ];
+          ensureUsers = [
+            {
+              name = "pw-user";
+              passwordFile = pkgs.writeText "password" "password";
+              ensureDBOwnership = true;
+            }
+          ];
         };
 
         services.postgresqlBackup = {
@@ -71,6 +80,14 @@ let
       machine.fail(check_count("SELECT * FROM sth;", 4))
       machine.succeed(check_count("SELECT xpath('/test/text()', doc) FROM xmltest;", 1))
 
+      with subtest("Connection with user password works correctly"):
+          machine.succeed(
+              "sudo -u postgres PGPASSWORD=password psql -h localhost -U pw-user -tc '\c'"
+          )
+          machine.fail(
+              "sudo -u postgres PGPASSWORD=wrong-password psql -h localhost -U pw-user -tc '\c'"
+          )
+
       with subtest("Backup service works"):
           machine.succeed(
               "systemctl start ${backupService}.service",
