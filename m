From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.types: init types.annotated.
Date: Mon, 25 Nov 2024 07:43:18 +0000
Message-ID: <358906.patch.77cc156e9fed@nixpkgs.nixlore.dev>
In-Reply-To: <358906@nixpkgs.nixlore.dev>
References: <358906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358906/commits/77cc156e9fed4d74306481c4bce4a47e66bb600f
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap types with arbitrary annotations

Example:

types.annotated { uiElement = password; } types.str
---
 lib/types.nix | 67 +++++++++++++++++++++++++++++++++++++++++++++++++--
 test.nix      | 58 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+), 2 deletions(-)
 create mode 100644 test.nix

diff --git a/lib/types.nix b/lib/types.nix
index 859782308084..5436a40352e7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -730,7 +730,7 @@ rec {
             else throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
         nestedTypes = tags;
         functor = defaultFunctor "attrTag" // {
-          type = { tags, ... }: types.attrTag tags;
+          type = { tags }: types.attrTag tags;
           payload = { inherit tags; };
           binOp =
             let
@@ -872,6 +872,69 @@ rec {
         in mergedOption.type;
     };
 
+
+    # Adds annotations to the type
+    # Those are stored internally in `functor.payload.annotation`
+    # Merge behavior:
+    # The annotation in itself is not merged in any way.
+    # Both types have exact same annotation -> ok
+    # Only one type has annotation -> ok (the annotation is propagated)
+    # Two differing annotations -> fail
+    annotated = annotation: elemType: mkOptionType {
+      # Inherit all attributes from the original type
+      inherit (elemType)
+        name
+        description
+        descriptionClass
+        check
+        getSubModules
+        substSubModules
+        emptyValue
+        getSubOptions
+        merge
+        nestedTypes
+        deprecationMessage;
+
+      # Add the annotation into the functor
+      functor = (fOrig:
+        let
+          origPayload = if fOrig.payload == null then {} else fOrig.payload;
+
+          # Add the annotation
+          payload = origPayload // {
+            inherit annotation;
+          };
+
+          isTrivial = fOrig.payload == null;
+          origBinOp = if fOrig.payload == null then (a: b: a) else fOrig.binOp;
+          # Wrapp the original binOp with an 'annotation' merging one.
+          binOp = a: b:
+            (
+            let
+              mergedAnnotation = if a.annotation == b.annotation
+              then a.annotation
+              else null;
+              mergedOrigPayload = (origBinOp a b);
+            in mergedOrigPayload // {
+              annotation = mergedAnnotation;
+            });
+
+          finalFunctor = fOrig // {
+            # This function is called by defaultTypeMerge
+            # with the mergedPayload to construct a new type.
+            type = payload:
+              if isTrivial then
+                annotated payload.annotation (types.${elemType.name})
+              else
+                annotated payload.annotation (types.${elemType.name} payload.elemType);
+
+            inherit binOp payload;
+          };
+        in
+          finalFunctor
+      ) elemType.functor;
+    };
+
     submoduleWith =
       { modules
       , specialArgs ? {}
@@ -1047,7 +1110,7 @@ rec {
            then functor.type mt1 mt2
            else null;
       functor = (defaultFunctor name) // {
-        type = { elemType, ... }: types.${name} elemType;
+        type = { elemType }: types.${name} elemType;
         payload = {
           wrapped = deprecatedWrappedAt "Unknown location";
           elemType = [ t1 t2 ];
diff --git a/test.nix b/test.nix
new file mode 100644
index 000000000000..1f9a1c41ff9b
--- /dev/null
+++ b/test.nix
@@ -0,0 +1,58 @@
+let
+  pkgs = import ./. {} ;
+  inherit (pkgs) lib;
+  inherit (lib) types;
+  inherit (pkgs.lib.types) annotated;
+in
+  {
+    test_has_annotation_trivial_type = let
+      type = annotated { test = 1;} (types.str);
+    in
+    {
+      expr = type.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+    test_merge_annotation_trivial_type = let
+      typeA = annotated { test = 1;} (types.str);
+      typeB = annotated { test = 1;} (types.str);
+      mergedType = types.defaultTypeMerge "" typeA.functor typeB.functor;
+    in
+    {
+      expr = mergedType.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+    test_has_annotation_composed_type = let
+      type = annotated { test = 1;} (types.attrsOf types.int);
+    in
+    {
+      expr = type.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+    test_merge_annotation_composed_type = let
+      typeA = annotated { test = 1;} (types.attrsOf types.int);
+      typeB = annotated { test = 1;} (types.attrsOf types.int);
+      mergedType = types.defaultTypeMerge "" typeA.functor typeB.functor;
+    in
+    {
+      expr = mergedType.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+    test_merge_annotation_composed_type_2 = let
+      typeA = annotated { test = 1;} (types.listOf types.int);
+      typeB = annotated { test = 1;} (types.listOf types.int);
+      mergedType = types.defaultTypeMerge "" typeA.functor typeB.functor;
+    in
+    {
+      expr = mergedType.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+    test_merge_annotation_composed_type_3 = let
+      typeA = annotated { test = 1;} (types.enum ["foo" "bar"]);
+      typeB = annotated { test = 1;} (types.enum ["foo" "bar"]);
+      mergedType = types.defaultTypeMerge "" typeA.functor typeB.functor;
+    in
+    {
+      expr = mergedType.functor.payload.annotation;
+      expected = { test = 1; };
+    };
+  }
\ No newline at end of file
