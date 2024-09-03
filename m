From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 07:36:39 +0000
Message-ID: <339195.patch.9a829a02366c@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195/commits/9a829a02366c0d0eb5a9f904dfc02a7fc71bb91e
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 60 +++++++++++++++++--
 1 file changed, 54 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 55b3dd282ec4..44d1ec1b0fa5 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -6,7 +6,8 @@ let
     concatMapStrings
     concatStringsSep
     const
-    elem
+    any
+    toLower
     filterAttrs
     isString
     literalExpression
@@ -155,7 +156,33 @@ in
       };
 
       ensureDatabases = mkOption {
-        type = types.listOf types.str;
+        type = types.listOf (types.oneOf [types.str (types.submodule {
+          options = {
+            name = mkOption {
+              type = types.str;
+              description = ''
+                Name of the database to ensure.
+              '';
+            };
+            withOptions = mkOption {
+              type = types.attrsOf types.str;
+              description = ''
+                The options to pass to the `CREATE DATABASE` statement.
+                The keys are the options and the values are the values to pass.
+
+                See: https://www.postgresql.org/docs/current/sql-createdatabase.html
+              '';
+              example = {
+                template = "template0";
+                encoding = "UTF8";
+                locale = "en_US.UTF-8";
+                lc_collate = "en_US.UTF-8";
+                lc_ctype = "en_US.UTF-8";
+              };
+              default = {};
+            };
+          };
+        })]);
         default = [];
         description = ''
           Ensures that the specified databases exist.
@@ -166,7 +193,17 @@ in
         example = [
           "gitea"
           "nextcloud"
+          {
+            name = "matrix-synapse";
+            withOptions = {
+              owner = "matrix-synapse";
+              template = "template0";
+              encoding = "UTF8";
+              locale = "C";
+            };
+          }
         ];
+        apply = dbs: map (db: if isString db then { name = db; withOptions = {}; } else db) dbs;
       };
 
       ensureUsers = mkOption {
@@ -462,7 +499,7 @@ in
   config = mkIf cfg.enable {
 
     assertions = map ({ name, ensureDBOwnership, ... }: {
-      assertion = ensureDBOwnership -> elem name cfg.ensureDatabases;
+      assertion = ensureDBOwnership -> any (db: db.name == name) cfg.ensureDatabases;
       message = ''
         For each database user defined with `services.postgresql.ensureUsers` and
         `ensureDBOwnership = true;`, a database with the same name must be defined
@@ -575,9 +612,20 @@ in
               rm -f "${cfg.dataDir}/.first_startup"
             fi
           '' + optionalString (cfg.ensureDatabases != []) ''
-            ${concatMapStrings (database: ''
-              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
-            '') cfg.ensureDatabases}
+            ${concatMapStrings (database:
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
+            ) cfg.ensureDatabases}
           '' + ''
             ${
               concatMapStrings
