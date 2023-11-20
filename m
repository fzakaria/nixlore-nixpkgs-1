From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: allow ensureDBOwnership to take DB name lists
Date: Mon, 20 Nov 2023 22:18:28 +0000
Message-ID: <268828.patch.60a0fc832eee@nixpkgs.nixlore.dev>
In-Reply-To: <268828@nixpkgs.nixlore.dev>
References: <268828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268828/commits/60a0fc832eee7066c8c4b4e74e75d02a1e8f7e90
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 36 ++++++++++++++-----
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a9067d5974a9..836dce59de47 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -193,12 +193,13 @@ in
             };
 
             ensureDBOwnership = mkOption {
-              type = types.bool;
+              type = with types; either bool (listOf str);
               default = false;
               description = mdDoc ''
-                Grants the user ownership to a database with the same name.
-                This database must be defined manually in
-                [](#opt-services.postgresql.ensureDatabases).
+                If true, grants the user ownership to a database with the same name.
+                This database must be defined manually in [](#opt-services.postgresql.ensureDatabases).
+
+                If set to a list, grants the user ownership to all databases in the list.
               '';
             };
 
@@ -456,7 +457,7 @@ in
   config = mkIf cfg.enable {
 
     assertions = map ({ name, ensureDBOwnership, ... }: {
-      assertion = ensureDBOwnership -> builtins.elem name cfg.ensureDatabases;
+      assertion = (ensureDBOwnership == true) -> builtins.elem name cfg.ensureDatabases;
       message = ''
         For each database user defined with `services.postgresql.ensureUsers` and
         `ensureDBOwnership = true;`, a database with the same name must be defined
@@ -464,6 +465,17 @@ in
 
         Offender: ${name} has not been found among databases.
       '';
+    }) cfg.ensureUsers
+    ++ map ({ name, ensureDBOwnership, ... }: let
+      badDBs = builtins.filter (x: !builtins.elem name cfg.ensureDatabases) ensureDBOwnership;
+    in {
+      assertion = (builtins.isList ensureDBOwnership) -> badDBs == [ ];
+      message = ''
+        Each database specified in `ensureDBOwnership` must be defined in
+        `services.postgresql.ensureDatabases`.
+
+        Offender: ${builtins.head badDBs} has not been found among databases.
+      '';
     }) cfg.ensureUsers;
     # `ensurePermissions` is now deprecated, let's avoid it.
     warnings = lib.optional (any ({ ensurePermissions, ... }: ensurePermissions != {}) cfg.ensureUsers) "
@@ -593,9 +605,15 @@ in
                       (database: permission: ''$PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"' '')
                       user.ensurePermissions
                     );
-                  dbOwnershipStmt = optionalString
-                    user.ensureDBOwnership
-                    ''$PSQL -tAc 'ALTER DATABASE "${user.name}" OWNER TO "${user.name}";' '';
+                  dbOwnershipStmts =
+                    let
+                      dbs =
+                        if user.ensureDBOwnership == true then [ user.name ]
+                        else if builtins.isList user.ensureDBOwnership then user.ensureDBOwnership
+                        else [ ];
+                    in
+                      builtins.concatStringsSep "\n"
+                        (map (name: ''$PSQL -tAc 'ALTER DATABASE "${name}" OWNER TO "${user.name}";' '') dbs);
 
                   filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
 
@@ -607,7 +625,7 @@ in
                   ${userPermissions}
                   ${userClauses}
 
-                  ${dbOwnershipStmt}
+                  ${dbOwnershipStmts}
                 ''
               )
               cfg.ensureUsers
