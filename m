From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] lib.attrsets: add helpers for nested attribute sets
Date: Fri, 03 Apr 2026 16:53:29 +0000
Message-ID: <506343.patch.e1d3439aa2fd@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/e1d3439aa2fd9204421116e14592da72ba2955a6
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165329.8HEEiYEj-oKw2Mh-fSZu7KDMgnu-eKGHwZU8xnr_J-0@z>

Add `lib.types.nestedAttrsOf`, as a nested attribute set of a given type.

Further add functions in `lib.attrsets` to process values of this type:

- `isNestedAttrsLeaf`
- `mapNestedAttrsWith`
- `mapNestedAttrs'`
- `concatMapNestedAttrsWith`
- `concatMapNestedAttrs'`

Note that recursion over this type may either require all or any of the
leaf types to be present.

While this type and its helpers are generic in function,
these will later be used for abstracting overc
variable-depth nested attrsets used in name-spacing for contract instances.
In that particular use-case, we may only presume for
part of the leaf type's keys to be present.

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/attrsets.nix                              | 219 ++++++++++++++++++
 lib/default.nix                               |   5 +
 lib/modules.nix                               |  43 ++++
 lib/tests/misc.nix                            | 210 +++++++++++++++++
 lib/tests/modules.sh                          |   5 +
 .../declare-nested-attrs-misshapen.nix        |  22 ++
 .../modules/declare-nested-attrs-unsound.nix  |  17 ++
 lib/tests/modules/declare-nested-attrs.nix    |  16 ++
 lib/tests/modules/types.nix                   |   1 +
 lib/types.nix                                 |  99 ++++++++
 10 files changed, 637 insertions(+)
 create mode 100644 lib/tests/modules/declare-nested-attrs-misshapen.nix
 create mode 100644 lib/tests/modules/declare-nested-attrs-unsound.nix
 create mode 100644 lib/tests/modules/declare-nested-attrs.nix

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index ed2fa9770410..a362e5b00d9a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2258,4 +2258,223 @@ rec {
       ) intersection;
     in
     (x // y) // mask;
+
+  /**
+    Determine whether a value is a leaf node when traversing a `nestedAttrsOf elemType` structure.
+
+    `isNestedAttrsLeaf :: ((String -> Bool) -> [String] -> Bool) -> OptionType -> Any -> Bool`
+
+    For scalar element types (e.g. `int`, `str`), uses the type's `.check`.
+    For submodule types, given their native type check works only after merge,
+    instead check key presence, controlled by `predicate` (`lib.any` or `lib.all`)
+    depending on whether the element submodule should allow additional keys.
+
+    # Inputs
+
+    `predicate`
+
+    : 1\. A predicate combinator: `lib.any` treats a value as a leaf if *any* key matches a declared option; `lib.all` requires *all* keys to match
+
+    `elemType`
+
+    : 2\. The element option type of the `nestedAttrsOf` structure
+
+    `v`
+
+    : 3\. The value to test
+
+    # Example
+
+    ```nix
+    let
+      elementType = types.submodule { options.result = mkOption { type = types.int; }; };
+    in
+      isNestedAttrsLeaf lib.any elementType { result = 1; }
+      # => true
+      isNestedAttrsLeaf lib.any elementType { a.b = { result = 1; }; }
+      # => false (intermediate attrset, no key matches "result")
+    ```
+  */
+  isNestedAttrsLeaf =
+    predicate: elemType: v:
+    let
+      # Top-level option names of the element type, used to detect leaves.
+      # Mirrors the heuristic in `nestedAttrsOf.merge`.
+      elemOptAttrs = elemType.getSubOptions [ ];
+    in
+    if elemOptAttrs == { } then
+      elemType.check v
+    else
+      lib.isAttrs v && predicate (k: elemOptAttrs ? ${k}) (lib.attrNames v);
+
+  /**
+    Map a function over all leaves in a `nestedAttrsOf` structure.
+
+    `mapNestedAttrsWith :: ((String -> Bool) -> [String] -> Bool) -> nestedAttrsOf a -> (a -> b) -> nestedAttrsOf a -> nestedAttrsOf b`
+
+    Traverses the nested attribute set recursively, applying `fn` only at leaf
+    values as determined by `isNestedAttrsLeaf predicate`. Intermediate attrset
+    nodes are preserved as-is in the output structure.
+
+    # Inputs
+
+    `predicate`
+
+    : 1\. Leaf-detection combinator: `lib.any` or `lib.all`
+
+    `type`
+
+    : 2\. A `nestedAttrsOf` option type whose element type identifies leaves
+
+    `fn`
+
+    : 3\. Function applied to each leaf value
+
+    `value`
+
+    : 4\. The nested attribute set (or leaf) to traverse
+
+    # Example
+
+    ```nix
+    mapNestedAttrsWith lib.any (types.nestedAttrsOf types.int) (x: x * 2) { a.b = 1; a.c = 3; d = 5; }
+    # => { a.b = 2; a.c = 6; d = 10; }
+    ```
+  */
+  mapNestedAttrsWith =
+    predicate:
+    let
+      recurse =
+        type: fn: value:
+        if isNestedAttrsLeaf predicate type.nestedTypes.elemType value then
+          fn value
+        else
+          mapAttrs (_: recurse type fn) value;
+    in
+    recurse;
+
+  /**
+    Map a function over all leaves in a `nestedAttrsOf` structure, preserving the structure.
+
+    `mapNestedAttrs' :: nestedAttrsOf a -> (a -> b) -> nestedAttrsOf a -> nestedAttrsOf b`
+
+    Traverses the nested attribute set recursively,
+    applying `fn` only at leaf values.
+    Intermediate attrset nodes are preserved as-is.
+    For submodule element types allowing additional keys,
+    while presuming no key of the nestred attrset structure is contained in the element submodule type.
+
+    # Inputs
+
+    `type`
+
+    : 1\. A `nestedAttrsOf` option type whose element type identifies leaves
+
+    `fn`
+
+    : 2\. Function applied to each leaf value; result replaces the leaf in the output
+
+    `value`
+
+    : 3\. The nested attribute set to traverse
+
+    # Example
+
+    ```nix
+    mapNestedAttrs' (types.nestedAttrsOf types.int) (x: x * 2) { a.b = 1; a.c = 3; d = 5; }
+    # => { a.b = 2; a.c = 6; d = 10; }
+    ```
+  */
+  mapNestedAttrs' = mapNestedAttrsWith lib.any;
+
+  /**
+    Like `concatMapNestedAttrs'`, but with a configurable leaf-detection predicate.
+
+    `concatMapNestedAttrsWith :: ((String -> Bool) -> [String] -> Bool) -> nestedAttrsOf elemType -> ([String] -> elemType -> AttrSet b) -> nestedAttrsOf elemType -> AttrSet b`
+
+    The `predicate` argument controls how submodule-typed leaves are detected from
+    intermediate namespace attrsets: pass `lib.any` (used by `concatMapNestedAttrs'`)
+    to treat a value as a leaf if *any* of its keys is a declared option of the element
+    type, or `lib.all` to require *all* keys to match.
+
+    # Inputs
+
+    `predicate`
+
+    : 1\. Leaf-detection combinator: `lib.any` or `lib.all`
+
+    `type`
+
+    : 2\. A `nestedAttrsOf` option type whose element type identifies leaves
+
+    `fn`
+
+    : 3\. Function called at each leaf: receives the path (list of strings) and leaf value, returns an attrset
+
+    `attrs`
+
+    : 4\. The nested attribute set to traverse
+
+    # Example
+
+    ```nix
+    concatMapNestedAttrsWith lib.all (nestedAttrsOf (submodule { options.result = mkOption { type = int; }; }))
+      (path: v: { ${concatStringsSep "." path} = v.result; })
+      { a.b = { result = 1; }; a.c = { result = 2; }; }
+    # => { "a.b" = 1; "a.c" = 2; }
+    ```
+  */
+  concatMapNestedAttrsWith =
+    predicate: type: fn:
+    let
+      recurse =
+        path: attrs:
+        lib.concatMapAttrs (
+          name: v:
+          if isNestedAttrsLeaf predicate type.nestedTypes.elemType v then
+            fn (path ++ [ name ]) v
+          else
+            recurse (path ++ [ name ]) v
+        ) attrs;
+    in
+    recurse [ ];
+
+  /**
+    Like `concatMapAttrs`, but recurses into nested attribute sets, calling `fn`
+    only at leaves as determined by the element type of the given `nestedAttrsOf` type.
+
+    The function `fn` receives the full path (as a list of strings) to the leaf
+    and the leaf value, and must return an attribute set to be merged into the result.
+
+    Leaf detection mirrors `nestedAttrsOf.merge`: for simple element types (e.g. `int`)
+    `elemType.check` is used directly; for submodule element types (whose `check = isAttrs`
+    cannot distinguish leaves from intermediate nodes) a value is treated as a leaf when
+    all of its keys are declared options of the element type.
+
+    `concatMapNestedAttrs' :: nestedAttrsOf elemType -> ([String] -> elemType -> AttrSet b) -> nestedAttrsOf elemType -> AttrSet b`
+
+    # Inputs
+
+    `type`
+
+    : 1\. A `nestedAttrsOf` option type whose element type identifies leaves
+
+    `fn`
+
+    : 2\. Function called at each leaf: receives the path (list of strings) and leaf value, returns an attrset
+
+    `attrs`
+
+    : 3\. The nested attribute set to traverse
+
+    # Example
+
+    ```nix
+    concatMapNestedAttrs' (nestedAttrsOf (submodule { options.result = mkOption { type = int; }; }))
+      (path: v: { ${concatStringsSep "." path} = v.result; })
+      { a.b = { result = 1; }; a.c = { result = 2; }; }
+    # => { "a.b" = 1; "a.c" = 2; }
+    ```
+  */
+  concatMapNestedAttrs' = concatMapNestedAttrsWith lib.any;
 }
diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..ff4c89321f4c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -256,6 +256,11 @@ let
         isAttrs
         intersectAttrs
         removeAttrs
+        isNestedAttrsLeaf
+        mapNestedAttrs'
+        mapNestedAttrsWith
+        concatMapNestedAttrsWith
+        concatMapNestedAttrs'
         ;
       inherit (self.lists)
         singleton
diff --git a/lib/modules.nix b/lib/modules.nix
index c5c935144ea6..5de5f6f5b135 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1435,6 +1435,48 @@ let
         inherit highestPrio;
       };
 
+  /**
+    Run the module-system property pipeline (`mkMerge` / `mkIf`
+    discharging followed by `mkOverride` priority filtering) on a list
+    of definitions.
+
+    Intended for option types that handle their own per-leaf priority
+    composition - e.g. tree-shaped types like `nestedAttrsOf` whose
+    `merge` walks into sub-paths that the top-level pipeline (run by
+    `mergeDefinitions`) doesn't reach. Returns the same shape as
+    `filterOverrides'`: a `values` list of definitions stripped of
+    their override wrappers, plus the surviving `highestPrio`.
+
+    `lib.modules.applyLeafProperties :: [{ file; value }] -> { values; highestPrio }`
+
+    # Inputs
+
+    `defs`
+
+    : 1\. List of `{ file, value }` definitions for one logical leaf.
+
+    # Example
+
+    ```nix
+    # Inside an option type's `merge`:
+    let
+      processed = lib.modules.applyLeafProperties subDefs;
+    in
+    elemType.merge loc processed.values
+    ```
+  */
+  applyLeafProperties =
+    defs:
+    filterOverrides' (
+      concatMap (
+        d:
+        map (v: {
+          inherit (d) file;
+          value = v;
+        }) (dischargeProperties d.value)
+      ) defs
+    );
+
   /**
     Sort a list of properties.  The sort priority of a property is
     defaultOrderPriority by default, but can be overridden by wrapping the property
@@ -2292,6 +2334,7 @@ private
   #       are just needed by types.nix, but are not meant to be consumed
   #       externally.
   inherit
+    applyLeafProperties
     defaultOrderPriority
     defaultOverridePriority
     doRename
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6c254cae232b..e61b113ca1d8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -78,6 +78,11 @@ let
     makeIncludePath
     makeOverridable
     mapAttrs
+    isNestedAttrsLeaf
+    mapNestedAttrsWith
+    mapNestedAttrs'
+    concatMapNestedAttrs'
+    concatMapNestedAttrsWith
     mapAttrsToListRecursive
     mapAttrsToListRecursiveCond
     mapCartesianProduct
@@ -2179,6 +2184,211 @@ runTests {
     };
   };
 
+  # mapNestedAttrsWith: flat input (no nesting) - fn applied directly to each value
+  testMapNestedAttrsFlat = {
+    expr = mapNestedAttrsWith lib.any (types.nestedAttrsOf types.int) (x: x * 2) {
+      a = 1;
+      b = 3;
+    };
+    expected = {
+      a = 2;
+      b = 6;
+    };
+  };
+
+  # mapNestedAttrsWith: nested input - fn applied only at leaves, attrset nodes preserved
+  testMapNestedAttrsNested = {
+    expr = mapNestedAttrsWith lib.any (types.nestedAttrsOf types.int) (x: x * 2) {
+      a.b = 1;
+      a.c = 3;
+      d = 5;
+    };
+    expected = {
+      a.b = 2;
+      a.c = 6;
+      d = 10;
+    };
+  };
+
+  # mapNestedAttrsWith: empty input
+  testMapNestedAttrsEmpty = {
+    expr = mapNestedAttrsWith lib.any (types.nestedAttrsOf types.int) (x: x + 1) { };
+    expected = { };
+  };
+
+  # mapNestedAttrs': flat input - equivalent to mapNestedAttrsWith lib.any
+  testMapNestedAttrsFlat' = {
+    expr = mapNestedAttrs' (types.nestedAttrsOf types.int) (x: x * 2) {
+      a = 1;
+      b = 3;
+    };
+    expected = {
+      a = 2;
+      b = 6;
+    };
+  };
+
+  # mapNestedAttrs': nested input - structure preserved, apply `fn` only at leaves
+  testMapNestedAttrsNested' = {
+    expr = mapNestedAttrs' (types.nestedAttrsOf types.int) (x: x * 2) {
+      a.b = 1;
+      a.c = 3;
+      d = 5;
+    };
+    expected = {
+      a.b = 2;
+      a.c = 6;
+      d = 10;
+    };
+  };
+
+  # mapNestedAttrs': multiple siblings at same level all transformed
+  testMapNestedAttrsSiblings' = {
+    expr =
+      let
+        elementType = types.submodule { options.v = lib.mkOption { type = types.int; }; };
+      in
+      mapNestedAttrs' (types.nestedAttrsOf elementType) (x: x.v) {
+        ns.a.v = 1;
+        ns.b.v = 2;
+        ns.c.v = 3;
+      };
+    expected = {
+      ns.a = 1;
+      ns.b = 2;
+      ns.c = 3;
+    };
+  };
+
+  # concatMapNestedAttrs': flat input - fn receives single-element path and leaf value
+  testConcatMapNestedAttrsFlat = {
+    expr =
+      concatMapNestedAttrs' (types.nestedAttrsOf types.int)
+        (path: x: { ${lib.concatStringsSep "." path} = x * 2; })
+        {
+          a = 1;
+          b = 3;
+        };
+    expected = {
+      a = 2;
+      b = 6;
+    };
+  };
+
+  # concatMapNestedAttrs': nested input - fn receives full path list and leaf value, result is flat
+  testConcatMapNestedAttrsNested = {
+    expr =
+      concatMapNestedAttrs' (types.nestedAttrsOf types.int)
+        (path: x: { ${lib.concatStringsSep "." path} = x; })
+        {
+          a.b = 1;
+          a.c = 2;
+          d = 3;
+        };
+    expected = {
+      "a.b" = 1;
+      "a.c" = 2;
+      d = 3;
+    };
+  };
+
+  # concatMapNestedAttrs': empty input
+  testConcatMapNestedAttrsEmpty' = {
+    expr = concatMapNestedAttrs' (types.nestedAttrsOf types.int) (path: x: {
+      ${lib.head path} = x;
+    }) { };
+    expected = { };
+  };
+
+  # isNestedAttrsLeaf: scalar type - leaf detected by elemType.check
+  testIsNestedAttrsLeafScalar = {
+    expr = isNestedAttrsLeaf lib.any types.int 42;
+    expected = true;
+  };
+
+  # isNestedAttrsLeaf: scalar type - non-leaf (attrset where int expected)
+  testIsNestedAttrsLeafScalarNonLeaf = {
+    expr = isNestedAttrsLeaf lib.any types.int { a = 1; };
+    expected = false;
+  };
+
+  # isNestedAttrsLeaf: submodule type with lib.any - leaf when any key matches declared option
+  testIsNestedAttrsLeafSubmoduleAny = {
+    expr =
+      let
+        elementType = types.submodule { options.foo = lib.mkOption { type = types.int; }; };
+      in
+      isNestedAttrsLeaf lib.any elementType {
+        foo = 1;
+        extra = "x";
+      };
+    expected = true;
+  };
+
+  # isNestedAttrsLeaf: submodule type with lib.all - non-leaf when not all keys match declared options
+  testIsNestedAttrsLeafSubmoduleAllFalse = {
+    expr =
+      let
+        elementType = types.submodule { options.foo = lib.mkOption { type = types.int; }; };
+      in
+      isNestedAttrsLeaf lib.all elementType {
+        foo = 1;
+        extra = "x";
+      };
+    expected = false;
+  };
+
+  # isNestedAttrsLeaf: submodule type - intermediate attrset not a leaf (no keys match)
+  testIsNestedAttrsLeafSubmoduleIntermediate = {
+    expr =
+      let
+        elementType = types.submodule { options.foo = lib.mkOption { type = types.int; }; };
+      in
+      isNestedAttrsLeaf lib.any elementType {
+        a.foo = 1;
+      };
+    expected = false;
+  };
+
+  # concatMapNestedAttrsWith: lib.all predicate - only detects leaves where all keys match declared options
+  testConcatMapNestedAttrsWithAll = {
+    expr =
+      let
+        elementType = types.submodule { options.foo = lib.mkOption { type = types.int; }; };
+      in
+      concatMapNestedAttrsWith lib.all (types.nestedAttrsOf elementType)
+        (path: v: { ${lib.concatStringsSep "." path} = v.foo; })
+        {
+          a = {
+            b.foo = 1;
+            c.foo = 2;
+          };
+        };
+    expected = {
+      "a.b" = 1;
+      "a.c" = 2;
+    };
+  };
+
+  # concatMapNestedAttrsWith: lib.any predicate - detects leaves even with extra keys alongside declared options
+  testConcatMapNestedAttrsWithAny = {
+    expr =
+      let
+        elementType = types.submodule { options.foo = lib.mkOption { type = types.int; }; };
+      in
+      concatMapNestedAttrsWith lib.any (types.nestedAttrsOf elementType)
+        (path: v: { ${lib.concatStringsSep "." path} = v.foo; })
+        {
+          a = {
+            foo = 1;
+            extra = "x";
+          };
+        };
+    expected = {
+      a = 1;
+    };
+  };
+
   testFilterAttrs = {
     expr = filterAttrs (n: v: n != "a" && (v.hello or false) == true) {
       a.hello = true;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 94aeea299e04..011c766ec607 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -438,6 +438,11 @@ checkConfigOutput '^"hello"$' config.packageInvalidIdentifier.pname ./declare-mk
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifier.defaultText.text ./declare-mkPackageOption.nix
 checkConfigOutput '^"pkgs\.\\"123\\"\.\\"with\\\\\\"quote\\"\.hello"$' options.packageInvalidIdentifierExample.example.text ./declare-mkPackageOption.nix
 
+# Check nestedAttrsOf
+checkConfigOutput '^3$' config.value.b.d.e ./declare-nested-attrs.nix
+checkConfigError 'A definition for option .* is not of type .*' config.value.b.f ./declare-nested-attrs-unsound.nix
+checkConfigError 'expected an attribute set with keys from \[request, result\]' config.value.consumer ./declare-nested-attrs-misshapen.nix
+
 # submoduleWith
 
 ## specialArgs should work
diff --git a/lib/tests/modules/declare-nested-attrs-misshapen.nix b/lib/tests/modules/declare-nested-attrs-misshapen.nix
new file mode 100644
index 000000000000..5f74092abc06
--- /dev/null
+++ b/lib/tests/modules/declare-nested-attrs-misshapen.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  options.value = lib.mkOption {
+    type = lib.types.nestedAttrsOf (
+      lib.types.submodule {
+        options = {
+          request = lib.mkOption {
+            type = lib.types.int;
+            default = 0;
+          };
+          result = lib.mkOption {
+            type = lib.types.int;
+            default = 0;
+          };
+        };
+      }
+    );
+    default = { };
+  };
+  # Misshapen: scalar where an attrset `{ request = ...; result = ...; }` was expected.
+  config.value.consumer = 1;
+}
diff --git a/lib/tests/modules/declare-nested-attrs-unsound.nix b/lib/tests/modules/declare-nested-attrs-unsound.nix
new file mode 100644
index 000000000000..4cc3ff23035e
--- /dev/null
+++ b/lib/tests/modules/declare-nested-attrs-unsound.nix
@@ -0,0 +1,17 @@
+{ lib, ... }:
+
+{
+  options = {
+    value = lib.mkOption {
+      type = lib.types.nestedAttrsOf lib.types.int;
+      default = {
+        a = 1;
+        b = {
+          c = 2;
+          d.e = 3;
+          f = "4";
+        };
+      };
+    };
+  };
+}
diff --git a/lib/tests/modules/declare-nested-attrs.nix b/lib/tests/modules/declare-nested-attrs.nix
new file mode 100644
index 000000000000..c10b357a2cee
--- /dev/null
+++ b/lib/tests/modules/declare-nested-attrs.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+
+{
+  options = {
+    value = lib.mkOption {
+      type = lib.types.nestedAttrsOf lib.types.int;
+      default = {
+        a = 1;
+        b = {
+          c = 2;
+          d.e = 3;
+        };
+      };
+    };
+  };
+}
diff --git a/lib/tests/modules/types.nix b/lib/tests/modules/types.nix
index 6b11defbae36..d1da9d457d0b 100644
--- a/lib/tests/modules/types.nix
+++ b/lib/tests/modules/types.nix
@@ -540,6 +540,7 @@ in
       # json & toml
       assert json.description == "JSON value";
       assert toml.description == "TOML value";
+      assert (types.nestedAttrsOf types.int).description == "nested attribute set of signed integer";
       # done
       "ok";
   };
diff --git a/lib/types.nix b/lib/types.nix
index f9ae3c82a172..a4eb8f0f452d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1795,6 +1795,105 @@ rec {
       nestedTypes.finalType = finalType;
     };
 
+  # `nestedAttrsOf elemType`: an attribute set nested to arbitrary depth whose
+  # leaves are of `elemType`. Namespace nodes recurse; leaves delegate to
+  # `elemType.merge`, so the element type owns how duplicate definitions at one
+  # leaf combine. A leaf that must tolerate agreeing duplicates simply uses an
+  # element type whose `merge` does so (e.g. `mergeEqualOption` instead of `raw`'s
+  # `mergeOneOption`) -- the nested type stays generic and hard-codes no duplicate
+  # handling of its own.
+  nestedAttrsOf =
+    elemType:
+    let
+      self = lib.types.mkOptionType {
+        name = "nestedAttrsOf";
+        description = "nested attribute set of ${elemType.description}";
+        descriptionClass = "composite";
+        nestedTypes.elemType = elemType;
+        check =
+          value: elemType.check value || (lib.isAttrs value && lib.all self.check (lib.attrValues value));
+
+        # Merge a list of definitions at a given location.
+        merge =
+          loc: defs:
+          let
+            # Collect all attribute names mentioned across every definition.
+            allNames = lib.unique (lib.concatMap (def: lib.attrNames def.value) defs);
+
+            # Top-level option names of the element type, used to detect leaves.
+            elemOptAttrs = elemType.getSubOptions [ ];
+
+            mergeAttr =
+              name:
+              let
+                # Narrow to the definitions that actually set this attribute,
+                # then run the module-system property pipeline on them so
+                # per-leaf priority wrappers
+                # (`mkOverride`/`mkDefault`/`mkOptionDefault`/`mkMerge`/`mkIf`)
+                # compose like they do at the top of an option. Without this,
+                # a tree-level `mkOptionDefault someTree` from one module is
+                # wiped out entirely by a normal-priority leaf override from
+                # another, and callers have to compose with
+                # `lib.recursiveUpdate` themselves.
+                rawSubDefs = lib.concatMap (
+                  def:
+                  lib.optional (def.value ? ${name}) {
+                    inherit (def) file;
+                    value = def.value.${name};
+                  }
+                ) defs;
+                subDefs = (lib.modules.applyLeafProperties rawSubDefs).values;
+
+                # Decide whether to recurse or delegate to the element type.
+                # We consider a value a leaf if its keys match the element type's known options.
+                # Otherwise it is an intermediate namespace attrset and we recurse.
+                # This is a way to cope with submodule types, as their `check` function accepts any attrset.
+                # While it would be nice to check their elements' types as well,
+                # the elements' types would only be available after merge.
+                isLeafLike = d: lib.all (k: elemOptAttrs ? ${k}) (lib.attrNames d.value);
+                goDeeper = lib.all (d: lib.isAttrs d.value && !isLeafLike d) subDefs;
+
+                # When the element type is a structured submodule (has known options)
+                # and a definition supplies a non-attrset, non-path value, throw a
+                # clear error instead of letting submodule.merge try to import it as
+                # a module path, which produces cryptic "doesn't represent an absolute
+                # path" or "No such file or directory" messages.
+                misshapen =
+                  if elemOptAttrs == { } then
+                    null
+                  else
+                    lib.findFirst (d: !lib.isAttrs d.value && !builtins.isPath d.value) null subDefs;
+              in
+              if misshapen != null then
+                throw ''
+                  In `${lib.options.showOption (loc ++ [ name ])}` (from ${misshapen.file}):
+                  expected an attribute set with keys from [${
+                    lib.concatStringsSep ", " (lib.filter (k: k != "_module") (lib.attrNames elemOptAttrs))
+                  }],
+                  but got a ${builtins.typeOf misshapen.value}.
+                  This usually means a level of nesting is missing — the body was written directly at the parent path instead of being wrapped under one of the expected keys.
+                ''
+              else if goDeeper then
+                self.merge (loc ++ [ name ]) subDefs
+              else
+                elemType.merge (loc ++ [ name ]) subDefs;
+          in
+          lib.genAttrs allNames mergeAttr;
+
+        # Forward sub-option/module machinery to the element type so that
+        # tooling (e.g. `nixos-option`) can still introspect leaf values.
+        getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<name>" ]);
+        getSubModules = elemType.getSubModules;
+        substSubModules = m: nestedAttrsOf (elemType.substSubModules m);
+
+        # Standard functor so the type integrates with lib.types combinators.
+        functor = (lib.types.defaultFunctor "nestedAttrsOf") // {
+          wrapped = elemType;
+        };
+      };
+    in
+    self;
+
   /**
     Augment the given type with an additional type check function.
 
