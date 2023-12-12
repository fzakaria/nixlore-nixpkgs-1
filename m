From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib.types.attrsOf: Use less intermediate arrays when merging defs
Date: Tue, 12 Dec 2023 08:39:17 +0000
Message-ID: <273737.patch.e18b2ec36f3e@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737/commits/e18b2ec36f3eb06c5cde1e00b9d81fca09905cec
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 4378568c141f..15a0b05072fe 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -20,6 +20,7 @@ let
     ;
   inherit (lib.lists)
     all
+    concatMap
     concatLists
     count
     elemAt
@@ -36,8 +37,10 @@ let
     filterAttrs
     hasAttr
     mapAttrs
+    listToAttrs
     optionalAttrs
     zipAttrsWith
+    nameValuePair
     ;
   inherit (lib.options)
     getFiles
@@ -555,11 +558,16 @@ rec {
       descriptionClass = "composite";
       check = isAttrs;
       merge = loc: defs:
-        mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
-            (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue
-          )
-          # Push down position info.
-          (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
+        let
+          defs' = (
+            zipAttrsWith
+            (name: defs: (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue)
+            # Push down position info.
+            (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs));
+        in
+        listToAttrs (concatMap (name: let
+          v = defs'.${name};
+        in if v ? value then [ (nameValuePair name v.value) ] else [ ]) (attrNames defs'));
       emptyValue = { value = {}; };
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
       getSubModules = elemType.getSubModules;
