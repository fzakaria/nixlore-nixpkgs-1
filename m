From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: add mergeTypes, a commutative type merger
Date: Sat, 05 Oct 2024 14:03:36 +0000
Message-ID: <346674.patch.d1a90d9dc60b@nixpkgs.nixlore.dev>
In-Reply-To: <346674@nixpkgs.nixlore.dev>
References: <346674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346674/commits/d1a90d9dc60b72f778932acca8c5688b9aff7acc
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helper method establishes type merging to be more commutative by
probing both types’ typeMerge functions. The first non-null result is
returned.
This makes typeMerge a more internal implementation detail.

All obvious calls to typeMerge in nixpkgs are also replaced with calls
to mergeTypes, to establish this more commutative behavior in the module
system.

As of now, all typeMerge implementations already behaved commutative, so
this does not introduce new functionality by itself. But this
improvement makes it possible to introduce one-sided type merging
capabilities in the future.
---
 lib/modules.nix                               |  2 +-
 lib/types.nix                                 | 38 +++++++++++++++++--
 .../development/option-types.section.md       |  3 ++
 3 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 3472085a763b..717956442796 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -749,7 +749,7 @@ let
     foldl' (res: opt:
       let t  = res.type;
           t' = opt.options.type;
-          mergedType = t.typeMerge t'.functor;
+          mergedType = types.mergeTypes t t';
           typesMergeable = mergedType != null;
           typeSet = if (bothHave "type") && typesMergeable
                        then { type = mergedType; }
diff --git a/lib/types.nix b/lib/types.nix
index 6c4a66c4e3c0..a734422b3d46 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -80,10 +80,42 @@ rec {
   };
 
 
+  /**
+    Merges two option types. The order of the two types should be irrelevant.
+
+    It uses their internal implementation given in typeMerge,
+    but in case the first type cannot merge itself with the second,
+    it also tests if the second type can merge itself with the first,
+    making this operation commutative.
+
+    # Example
+
+    ```nix
+    mergeTypes (enum [ "first" ]) (enum [ "second" ])
+    ```
+
+    # Type
+
+    ```
+    mergeTypes :: AttrSet -> AttrSet -> AttrSet
+    ```
+
+    # Arguments
+
+    - [t1] first type to merge
+    - [t2] second type to merge
+   */
+  mergeTypes = t1: t2:
+    let
+      m1 = t1.typeMerge t2.functor;
+      m2 = t2.typeMerge t1.functor;
+    in
+    if m1 != null then m1 else m2;
+
   # Default type merging function
   # takes two type functors and return the merged type
   defaultTypeMerge = f: f':
-    let wrapped = f.wrapped.typeMerge f'.wrapped.functor;
+    let wrapped = mergeTypes f.wrapped f'.wrapped;
         payload = f.binOp f.payload f'.payload;
     in
     # cannot merge different types
@@ -991,8 +1023,8 @@ rec {
                then t2.merge loc defs
           else mergeOneOption loc defs;
       typeMerge = f':
-        let mt1 = t1.typeMerge (elemAt f'.wrapped 0).functor;
-            mt2 = t2.typeMerge (elemAt f'.wrapped 1).functor;
+        let mt1 = mergeTypes t1 (elemAt f'.wrapped 0);
+            mt2 = mergeTypes t2 (elemAt f'.wrapped 1);
         in
            if (name == f'.name) && (mt1 != null) && (mt2 != null)
            then functor.type mt1 mt2
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b44a84553b37..9a64286fb57b 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -687,6 +687,9 @@ The only required parameter is `name`.
     Note: There is a generic `defaultTypeMerge` that work with most of
     value and composed types.
 
+    Note: This is to define the type merge behavior. To merge types, use
+    `lib.types.mergeTypes`.
+
 `functor`
 
 :   An attribute set representing the type. It is used for type
