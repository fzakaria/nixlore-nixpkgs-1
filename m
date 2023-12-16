From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: add ensurePasswordFile option
Date: Sat, 16 Dec 2023 22:23:31 +0000
Message-ID: <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
In-Reply-To: <274837@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837/commits/70b5a8725cc51b286b451f87b7e7eb629f26ecc9
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index ed5915735730..4d970250ff88 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -161,6 +161,14 @@ in
               '';
             };
 
+            ensurePasswordFile = mkOption {
+              type = types.nullOr types.path;
+              description = ''
+                Path to a file containing the password of the user.
+              '';
+              default = null;
+            };
+
             ensurePermissions = mkOption {
               type = types.attrsOf types.str;
               default = {};
@@ -597,12 +605,24 @@ in
                   clauseSqlStatements = attrValues (mapAttrs (n: v: if v then n else "no${n}") filteredClauses);
 
                   userClauses = ''$PSQL -tAc 'ALTER ROLE "${user.name}" ${concatStringsSep " " clauseSqlStatements}' '';
+
+                  ensureUserPasswords = lib.optionalString (user.ensurePasswordFile != null) ''
+                    $PSQL -tA <<'EOF'
+                      DO $$
+                      DECLARE password TEXT;
+                      BEGIN
+                        password := trim(both from replace(pg_read_file('${user.ensurePasswordFile}'), E'\n', '''));
+                        EXECUTE format('ALTER ROLE ${user.name} WITH PASSWORD '''%s''';', password);
+                      END $$;
+                    EOF
+                  '';
                 in ''
                   $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
                   ${userPermissions}
                   ${userClauses}
 
                   ${dbOwnershipStmt}
+                  ${ensureUserPasswords}
                 ''
               )
               cfg.ensureUsers
