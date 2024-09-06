From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! fixup! services.postgresql: Improve ensureDatabases
Date: Fri, 06 Sep 2024 04:25:17 +0000
Message-ID: <339977.patch.e6ee66e5f95a@nixpkgs.nixlore.dev>
In-Reply-To: <339977@nixpkgs.nixlore.dev>
References: <339977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339977/commits/e6ee66e5f95ad6d19329b420e4c6e1b244ca6328
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 37 +++++++------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index eb1243fc847c..681914c23f22 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -203,6 +203,7 @@ in
             };
           }
         ];
+        apply = dbs: map (db: if isString db then { name = db; withOptions = {}; } else db) dbs;
       };
 
       ensureUsers = mkOption {
@@ -498,12 +499,7 @@ in
   config = mkIf cfg.enable {
 
     assertions = map ({ name, ensureDBOwnership, ... }: {
-      assertion = ensureDBOwnership -> any (db:
-        if builtins.isString db then
-          db == name
-        else
-          db.name == name
-      ) cfg.ensureDatabases;
+      assertion = ensureDBOwnership -> any (db: db.name == name) cfg.ensureDatabases;
       message = ''
         For each database user defined with `services.postgresql.ensureUsers` and
         `ensureDBOwnership = true;`, a database with the same name must be defined
@@ -616,23 +612,18 @@ in
             fi
           '' + optionalString (cfg.ensureDatabases != []) ''
             ${concatMapStrings (database:
-              if builtins.isString database then
-                ''
-                  $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
-                ''
-              else
-                let
-                  name = database.name;
-                  options = lib.mapAttrsToList (k: v: "${k} = ${
-                    if toLower k == "owner" then "\\\"${v}\\\""
-                    else if toLower k == "template" then "${v}"
-                    else "'${v}'"
-                  }") database.withOptions;
-                  optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";
-                in
-                ''
-                  $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${name}'" | grep -q 1 || $PSQL -tAc "CREATE DATABASE \"${name}\" ${optionsStr}"
-                ''
+              let
+                name = database.name;
+                options = lib.mapAttrsToList (k: v: "${k} = ${
+                  if toLower k == "owner" then "\\\"${v}\\\""
+                  else if toLower k == "template" then "${v}"
+                  else "'${v}'"
+                }") database.withOptions;
+                optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";
+              in
+              ''
+                $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${name}'" | grep -q 1 || $PSQL -tAc "CREATE DATABASE \"${name}\" ${optionsStr}"
+              ''
             ) cfg.ensureDatabases}
           '' + ''
             ${
