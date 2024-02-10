From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Sat, 10 Feb 2024 14:30:01 +0000
Message-ID: <287788.patch.691572e3d6a1@nixpkgs.nixlore.dev>
In-Reply-To: <287788@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788/commits/691572e3d6a1d7e9aebf7d61cf337c651f255d8c
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index d3fd6db6aea1..3335f72384d0 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -157,11 +157,13 @@ in
             };
 
             ensureDBOwnership = mkOption {
-              type = types.bool;
+              type = with types; oneOf [(listOf str) bool];
               default = false;
               description = mdDoc ''
-                Grants the user ownership to a database with the same name.
-                This database must be defined manually in
+                When set to true it grants the user ownership to a database with the same name.
+                When set to a list of strings it grants the user ownership those databases.
+
+                These databases must be defined manually in
                 [](#opt-services.postgresql.ensureDatabases).
               '';
             };
@@ -438,11 +440,14 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = map ({ name, ensureDBOwnership, ... }: {
-      assertion = ensureDBOwnership -> builtins.elem name cfg.ensureDatabases;
+    assertions = map ({ name, ensureDBOwnership, ... }: let
+        dbOwnershipList = if builtins.isList ensureDBOwnership then ensureDBOwnership else if ensureDBOwnership then [name] else [];
+      in {
+      assertion = builtins.all (db: builtins.elem db cfg.ensureDatabases) dbOwnershipList;
       message = ''
         For each database user defined with `services.postgresql.ensureUsers` and
-        `ensureDBOwnership = true;`, a database with the same name must be defined
+        `ensureDBOwnership = true;` or `ensureDBOwnership = ["db_name"];`,
+        a database with the same name must be defined
         in `services.postgresql.ensureDatabases`.
 
         Offender: ${name} has not been found among databases.
@@ -559,9 +564,10 @@ in
               concatMapStrings
               (user:
               let
-                  dbOwnershipStmt = optionalString
-                    user.ensureDBOwnership
-                    ''$PSQL -tAc 'ALTER DATABASE "${user.name}" OWNER TO "${user.name}";' '';
+                  dbOwnershipStmts = let
+                    dbOwnershipList = if builtins.isList user.ensureDBOwnership then user.ensureDBOwnership else if user.ensureDBOwnership then [user.name] else [];
+                  in concatStringsSep "\n"
+                    (builtins.map (db: ''$PSQL -tAc 'ALTER DATABASE "${db}" OWNER TO "${user.name}";' '') dbOwnershipList);
 
                   filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
 
@@ -572,7 +578,7 @@ in
                   $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
                   ${userClauses}
 
-                  ${dbOwnershipStmt}
+                  ${dbOwnershipStmts}
                 ''
               )
               cfg.ensureUsers
