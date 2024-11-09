From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.types: improve performance on attrsWith
Date: Sat, 09 Nov 2024 10:23:02 +0000
Message-ID: <354738.patch.399e582e18d5@nixpkgs.nixlore.dev>
In-Reply-To: <354738@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738/commits/399e582e18d54768edf9404dce6c4b03d3ac2001
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 42 +++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index caa7b6e7b5f2..dd1e8ab9d016 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -597,17 +597,31 @@ rec {
 
     # base type for lazyAttrsOf and attrsOf
     attrsWith =
-    {
-      elemType,
-      lazy ? false,
-    }:
     let
-      typeName = if lazy then "lazyAttrsOf" else "attrsOf";
       # Push down position info.
       pushPositions = map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value);
+      binOp = lhs: rhs:
+        let
+          elemType = lhs.elemType.typeMerge rhs.elemType.functor;
+          lazy =
+            if lhs.lazy == rhs.lazy then
+              lhs.lazy
+            else
+              null;
+        in
+        if elemType == null || lazy == null then
+          null
+        else
+          {
+            inherit elemType lazy;
+          };
     in
+    {
+      elemType,
+      lazy ? false,
+    }:
     mkOptionType {
-      name = typeName;
+      name = if lazy then "lazyAttrsOf" else "attrsOf";
       description = (if lazy then "lazy attribute set" else "attribute set") + " of ${optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType}";
       descriptionClass = "composite";
       check = isAttrs;
@@ -642,21 +656,7 @@ rec {
           # Important!: Add new function attributes here in case of future changes
           inherit elemType lazy;
         };
-        binOp = lhs: rhs:
-          let
-            elemType = lhs.elemType.typeMerge rhs.elemType.functor;
-            lazy =
-              if lhs.lazy == rhs.lazy then
-                lhs.lazy
-              else
-                null;
-          in
-          if elemType == null || lazy == null then
-            null
-          else
-            {
-              inherit elemType lazy;
-            };
+        inherit binOp;
       };
       nestedTypes.elemType = elemType;
     };
