From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/postgresql: fix ensureDatabases.*.withOptions escaping issue
Date: Tue, 03 Sep 2024 07:36:40 +0000
Message-ID: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195/commits/6ca042d09db31339aeec3fed5ed6ea3b93359dea
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 44d1ec1b0fa5..7502e25ed002 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -7,6 +7,7 @@ let
     concatStringsSep
     const
     any
+    elem
     toLower
     filterAttrs
     isString
@@ -614,11 +615,13 @@ in
           '' + optionalString (cfg.ensureDatabases != []) ''
             ${concatMapStrings (database:
               let
+                pg-ident = s: "\\\"${builtins.replaceStrings ["\""] ["\"\""] s}\\\"";
+                pg-str = s: "'${builtins.replaceStrings ["'"] ["''"] s}'";
                 name = database.name;
                 options = lib.mapAttrsToList (k: v: "${k} = ${
-                  if toLower k == "owner" then "\\\"${v}\\\""
-                  else if toLower k == "template" then "${v}"
-                  else "'${v}'"
+                  if elem (toLower k) ["owner" "template" "tablespace"] then (pg-ident v)
+                  else if elem (toLower k) ["connection limit" "oid"] then "${v}" # int
+                  else (pg-str v) # for ["encoding" "strategy" "locale" "lc_collate" "lc_ctype" "icu_locale" "icu_rules" "locale_provider" "collation_version"]
                 }") database.withOptions;
                 optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";
               in
