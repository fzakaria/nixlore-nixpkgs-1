From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/types: Add deprecation to attrsWith
Date: Sat, 09 Nov 2024 10:22:59 +0000
Message-ID: <354738.patch.45f0035a83ed@nixpkgs.nixlore.dev>
In-Reply-To: <354738@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738/commits/45f0035a83ed4016f5f4504b1810148143f980f3
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: @infinisil
---
 lib/modules.nix | 29 ++++++++++++++++++++++++++---
 lib/types.nix   | 38 ++++++++++++++++++++++++--------------
 2 files changed, 50 insertions(+), 17 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 855ffaf25ed8..2294585723ba 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -751,9 +751,32 @@ let
           t' = opt.options.type;
           mergedType = t.typeMerge t'.functor;
           typesMergeable = mergedType != null;
-          typeSet = if (bothHave "type") && typesMergeable
-                       then { type = mergedType; }
-                       else {};
+
+          # TODO: Remove this when all downstream reliances of internals: 'functor.wrapped' are sufficiently migrated.
+          # A function that adds the deprecated wrapped message to a type.
+          addDeprecatedWrapped = t:
+            t // {
+              functor = t.functor // {
+                wrapped = t.functor.wrappedDeprecationMessage {
+                  inherit loc;
+                };
+              };
+            };
+
+          mergedType' =
+            if mergedType ? functor.wrappedDeprecationMessage then
+              addDeprecatedWrapped mergedType
+            else
+              mergedType;
+
+          typeSet =
+            if (bothHave "type") && typesMergeable then
+              { type = mergedType'; }
+            else if opt.options ? type && opt.options.type ? functor.wrappedDeprecationMessage then
+              { type = addDeprecatedWrapped opt.options.type; }
+            else
+              {};
+
           bothHave = k: opt.options ? ${k} && res ? ${k};
       in
       if bothHave "default" ||
diff --git a/lib/types.nix b/lib/types.nix
index a286f16227a0..41c53ec89ba6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -83,11 +83,15 @@ rec {
   # Default type merging function
   # takes two type functors and return the merged type
   defaultTypeMerge = f: f':
-    let mergedWrapped = f.wrapped.typeMerge f'.wrapped.functor;
-        mergedPayload = f.binOp f.payload f'.payload;
+    let
+      mergedWrapped = f.wrapped.typeMerge f'.wrapped.functor;
+      mergedPayload = f.binOp f.payload f'.payload;
+
+      hasPayload = assert (f'.payload != null) == (f.payload != null); f.payload != null;
+      hasWrapped = assert (f'.wrapped != null) == (f.wrapped != null); f.wrapped != null;
 
-        hasPayload = assert (f'.payload != null) == (f.payload != null); f.payload != null;
-        hasWrapped = assert (f'.wrapped != null) == (f.wrapped != null); f.wrapped != null;
+      typeFromPayload = if mergedPayload == null then null else f.type mergedPayload;
+      typeFromWrapped = if mergedWrapped == null then null else f.type mergedWrapped;
     in
     # Abort early: cannot merge different types
     if f.name != f'.name
@@ -95,23 +99,23 @@ rec {
     else
 
     if hasPayload then
-      if hasWrapped then
+      # Just return the payload if returning wrapped is deprecated
+      if f ? wrappedDeprecationMessage then
+        typeFromPayload
+      else if hasWrapped then
         # Has both wrapped and payload
         throw ''
           Type ${f.name} defines both `functor.payload` and `functor.wrapped` at the same time, which is not supported.
 
           Use either `functor.payload` or `functor.wrapped` but not both.
 
-          If your code worked before remove `functor.payload` from the type definition.
+          If your code worked before remove either `functor.wrapped` or `functor.payload` from the type definition.
         ''
       else
-        # Has payload
-        if mergedPayload == null then null else f.type mergedPayload
+        typeFromPayload
     else
       if hasWrapped then
-        # Has wrapped
-        # TODO(@hsjobeki): This could also be a warning and removed in the future
-        if mergedWrapped == null then null else f.type mergedWrapped
+        typeFromWrapped
       else
         f.type;
 
@@ -592,7 +596,8 @@ rec {
     lazyAttrsOf = elemType: attrsWith { inherit elemType; lazy = true; };
 
     # base type for lazyAttrsOf and attrsOf
-    attrsWith = {
+    attrsWith =
+    {
       elemType,
       lazy ? false,
     }:
@@ -630,8 +635,13 @@ rec {
       getSubModules = elemType.getSubModules;
       substSubModules = m: attrsWith { elemType = elemType.substSubModules m; inherit lazy; };
       functor = defaultFunctor "attrsWith" // {
-        # TODO: This breaks stuff
-        # wrapped = elemType;
+        wrappedDeprecationMessage = { loc }: lib.warn ''
+            Using 'functor.wrapped' on option types will be deprecated.
+
+            Use 'nestedTypes.elemType' instead.
+
+            option: '${showOption loc}'
+          '' elemType;
         payload = {
           # Important!: Add new function attributes here in case of future changes
           inherit elemType lazy;
