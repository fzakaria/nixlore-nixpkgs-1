From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib.types: improve performance on attrsWith
Date: Tue, 03 Dec 2024 09:06:00 +0000
Message-ID: <361391.patch.58c115499f8c@nixpkgs.nixlore.dev>
In-Reply-To: <361391@nixpkgs.nixlore.dev>
References: <361391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361391/commits/58c115499f8c395d151ba9dba4a18c7734650649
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
