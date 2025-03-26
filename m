From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add overrideRocqDerivation
Date: Wed, 26 Mar 2025 12:43:16 +0000
Message-ID: <393385.patch.8305b27a3b40@nixpkgs.nixlore.dev>
In-Reply-To: <393385@nixpkgs.nixlore.dev>
References: <393385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393385/commits/8305b27a3b40452cee54617688d51009adbbae9e
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/rocq-core/default.nix       |   2 +-
 pkgs/build-support/coq/extra-lib.nix          | 209 +----------------
 pkgs/build-support/rocq/default.nix           |   2 +-
 pkgs/build-support/rocq/extra-lib-common.nix  | 210 ++++++++++++++++++
 pkgs/build-support/rocq/extra-lib.nix         |  56 +++++
 pkgs/top-level/rocq-packages.nix              |   2 +-
 6 files changed, 271 insertions(+), 210 deletions(-)
 create mode 100644 pkgs/build-support/rocq/extra-lib-common.nix
 create mode 100644 pkgs/build-support/rocq/extra-lib.nix

diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index ec6a132f340f..f6e29ea91aff 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -12,7 +12,7 @@
 , version, rocq-version ? null
 }@args:
 let
-  lib = import ../../../../build-support/coq/extra-lib.nix { inherit (args) lib; };
+  lib = import ../../../../build-support/rocq/extra-lib.nix { inherit (args) lib; };
 
   release = {
    "9.0.0".sha256 = "sha256-GRwYSvrJGiPD+I82gLOgotb+8Ra5xHZUJGcNwxWqZkU=";
diff --git a/pkgs/build-support/coq/extra-lib.nix b/pkgs/build-support/coq/extra-lib.nix
index c3cb5deda809..6b6d286c9dc9 100644
--- a/pkgs/build-support/coq/extra-lib.nix
+++ b/pkgs/build-support/coq/extra-lib.nix
@@ -1,212 +1,7 @@
 { lib }:
 
-let
-  inherit (lib)
-    all
-    concatStringsSep
-    findFirst
-    flip
-    getAttr
-    head
-    isFunction
-    length
-    recursiveUpdate
-    splitVersion
-    tail
-    take
-    versionAtLeast
-    versionOlder
-    zipListsWith
-    ;
-in
-recursiveUpdate lib (rec {
-
-  versions =
-    let
-      truncate = n: v: concatStringsSep "." (take n (splitVersion v));
-      opTruncate =
-        op: v0: v:
-        let
-          n = length (splitVersion v0);
-        in
-        op (truncate n v) (truncate n v0);
-    in
-    rec {
-
-      /*
-        Get string of the first n parts of a version string.
-
-        Example:
-        - truncate 2 "1.2.3-stuff"
-          => "1.2"
-
-        - truncate 4 "1.2.3-stuff"
-          => "1.2.3.stuff"
-      */
-
-      inherit truncate;
-
-      /*
-        Get string of the first three parts (major, minor and patch)
-        of a version string.
-
-        Example:
-          majorMinorPatch "1.2.3-stuff"
-          => "1.2.3"
-      */
-      majorMinorPatch = truncate 3;
-
-      /*
-        Version comparison predicates,
-          - isGe v0 v <-> v is greater or equal than v0   [*]
-          - isLe v0 v <-> v is lesser  or equal than v0   [*]
-          - isGt v0 v <-> v is strictly greater than v0   [*]
-          - isLt v0 v <-> v is strictly lesser  than v0   [*]
-          - isEq v0 v <-> v is equal to v0                [*]
-          - range low high v <-> v is between low and high [**]
-
-        [*]  truncating v to the same number of digits as v0
-        [**] truncating v to low for the lower bound and high for the upper bound
-
-          Examples:
-          - isGe "8.10" "8.10.1"
-            => true
-          - isLe "8.10" "8.10.1"
-            => true
-          - isGt "8.10" "8.10.1"
-            => false
-          - isGt "8.10.0" "8.10.1"
-            => true
-          - isEq "8.10" "8.10.1"
-            => true
-          - range "8.10" "8.11" "8.11.1"
-            => true
-          - range "8.10" "8.11+" "8.11.0"
-            => false
-          - range "8.10" "8.11+" "8.11+beta1"
-            => false
-      */
-      isGe = opTruncate versionAtLeast;
-      isGt = opTruncate (flip versionOlder);
-      isLe = opTruncate (flip versionAtLeast);
-      isLt = opTruncate versionOlder;
-      isEq = opTruncate pred.equal;
-      range = low: high: pred.inter (versions.isGe low) (versions.isLe high);
-    };
-
-  /*
-    Returns a list of list, splitting it using a predicate.
-     This is analogous to builtins.split sep list,
-     with a predicate as a separator and a list instead of a string.
-
-    Type: splitList :: (a -> bool) -> [a] -> [[a]]
-
-    Example:
-      splitList (x: x == "x") [ "y" "x" "z" "t" ]
-      => [ [ "y" ] "x" [ "z" "t" ] ]
-  */
-  splitList =
-    pred: l: # put in file lists
-    let
-      loop = (
-        vv: v: l:
-        if l == [ ] then
-          vv ++ [ v ]
-        else
-          let
-            hd = head l;
-            tl = tail l;
-          in
-          if pred hd then
-            loop (
-              vv
-              ++ [
-                v
-                hd
-              ]
-            ) [ ] tl
-          else
-            loop vv (v ++ [ hd ]) tl
-      );
-    in
-    loop [ ] [ ] l;
-
-  pred = {
-    # Predicate intersection, union, and complement
-    inter =
-      p: q: x:
-      p x && q x;
-    union =
-      p: q: x:
-      p x || q x;
-    compl = p: x: !p x;
-    true = p: true;
-    false = p: false;
-
-    # predicate "being equal to y"
-    equal = y: x: x == y;
-  };
-
-  /*
-    Emulate a "switch - case" construct,
-    instead of relying on `if then else if ...`
-  */
-  /*
-    Usage:
-    ```nix
-    switch-if [
-      if-clause-1
-      ..
-      if-clause-k
-    ] default-out
-    ```
-    where a if-clause has the form `{ cond = b; out = r; }`
-    the first branch such as `b` is true
-  */
-
-  switch-if = c: d: (findFirst (getAttr "cond") { } c).out or d;
-
-  /*
-    Usage:
-    ```nix
-    switch x [
-      simple-clause-1
-      ..
-      simple-clause-k
-    ] default-out
-    ```
-    where a simple-clause has the form `{ case = p; out = r; }`
-    the first branch such as `p x` is true
-    or
-    ```nix
-    switch [ x1 .. xn ] [
-      complex-clause-1
-      ..
-      complex-clause-k
-    ] default-out
-    ```
-    where a complex-clause is either a simple-clause
-    or has the form { cases = [ p1 .. pn ]; out = r; }
-    in which case the first branch such as all `pi x` are true
-
-    if the variables p are not functions,
-    they are converted to a equal p
-    if out is missing the default-out is taken
-  */
-
-  switch =
-    var: clauses: default:
-    with pred;
-    let
-      compare = f: if isFunction f then f else equal f;
-      combine =
-        cl: var:
-        if cl ? case then compare cl.case var else all (equal true) (zipListsWith compare cl.cases var);
-    in
-    switch-if (map (cl: {
-      cond = combine cl var;
-      inherit (cl) out;
-    }) clauses) default;
+lib.recursiveUpdate lib (
+  import ../rocq/extra-lib-common.nix { inherit lib; } // {
 
   /*
     Override arguments to mkCoqDerivation for a Coq library.
diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
index 367b4b8666b8..83399ac62049 100644
--- a/pkgs/build-support/rocq/default.nix
+++ b/pkgs/build-support/rocq/default.nix
@@ -9,7 +9,7 @@
 }@args:
 
 let
-  lib = import ../coq/extra-lib.nix {
+  lib = import ./extra-lib.nix {
     inherit (args) lib;
   };
 
diff --git a/pkgs/build-support/rocq/extra-lib-common.nix b/pkgs/build-support/rocq/extra-lib-common.nix
new file mode 100644
index 000000000000..db361d265880
--- /dev/null
+++ b/pkgs/build-support/rocq/extra-lib-common.nix
@@ -0,0 +1,210 @@
+{ lib }:
+
+let
+  inherit (lib)
+    all
+    concatStringsSep
+    findFirst
+    flip
+    getAttr
+    head
+    isFunction
+    length
+    recursiveUpdate
+    splitVersion
+    tail
+    take
+    versionAtLeast
+    versionOlder
+    zipListsWith
+    ;
+in
+rec {
+
+  versions =
+    let
+      truncate = n: v: concatStringsSep "." (take n (splitVersion v));
+      opTruncate =
+        op: v0: v:
+        let
+          n = length (splitVersion v0);
+        in
+        op (truncate n v) (truncate n v0);
+    in
+    rec {
+
+      /*
+        Get string of the first n parts of a version string.
+
+        Example:
+        - truncate 2 "1.2.3-stuff"
+          => "1.2"
+
+        - truncate 4 "1.2.3-stuff"
+          => "1.2.3.stuff"
+      */
+
+      inherit truncate;
+
+      /*
+        Get string of the first three parts (major, minor and patch)
+        of a version string.
+
+        Example:
+          majorMinorPatch "1.2.3-stuff"
+          => "1.2.3"
+      */
+      majorMinorPatch = truncate 3;
+
+      /*
+        Version comparison predicates,
+          - isGe v0 v <-> v is greater or equal than v0   [*]
+          - isLe v0 v <-> v is lesser  or equal than v0   [*]
+          - isGt v0 v <-> v is strictly greater than v0   [*]
+          - isLt v0 v <-> v is strictly lesser  than v0   [*]
+          - isEq v0 v <-> v is equal to v0                [*]
+          - range low high v <-> v is between low and high [**]
+
+        [*]  truncating v to the same number of digits as v0
+        [**] truncating v to low for the lower bound and high for the upper bound
+
+          Examples:
+          - isGe "8.10" "8.10.1"
+            => true
+          - isLe "8.10" "8.10.1"
+            => true
+          - isGt "8.10" "8.10.1"
+            => false
+          - isGt "8.10.0" "8.10.1"
+            => true
+          - isEq "8.10" "8.10.1"
+            => true
+          - range "8.10" "8.11" "8.11.1"
+            => true
+          - range "8.10" "8.11+" "8.11.0"
+            => false
+          - range "8.10" "8.11+" "8.11+beta1"
+            => false
+      */
+      isGe = opTruncate versionAtLeast;
+      isGt = opTruncate (flip versionOlder);
+      isLe = opTruncate (flip versionAtLeast);
+      isLt = opTruncate versionOlder;
+      isEq = opTruncate pred.equal;
+      range = low: high: pred.inter (versions.isGe low) (versions.isLe high);
+    };
+
+  /*
+    Returns a list of list, splitting it using a predicate.
+     This is analogous to builtins.split sep list,
+     with a predicate as a separator and a list instead of a string.
+
+    Type: splitList :: (a -> bool) -> [a] -> [[a]]
+
+    Example:
+      splitList (x: x == "x") [ "y" "x" "z" "t" ]
+      => [ [ "y" ] "x" [ "z" "t" ] ]
+  */
+  splitList =
+    pred: l: # put in file lists
+    let
+      loop = (
+        vv: v: l:
+        if l == [ ] then
+          vv ++ [ v ]
+        else
+          let
+            hd = head l;
+            tl = tail l;
+          in
+          if pred hd then
+            loop (
+              vv
+              ++ [
+                v
+                hd
+              ]
+            ) [ ] tl
+          else
+            loop vv (v ++ [ hd ]) tl
+      );
+    in
+    loop [ ] [ ] l;
+
+  pred = {
+    # Predicate intersection, union, and complement
+    inter =
+      p: q: x:
+      p x && q x;
+    union =
+      p: q: x:
+      p x || q x;
+    compl = p: x: !p x;
+    true = p: true;
+    false = p: false;
+
+    # predicate "being equal to y"
+    equal = y: x: x == y;
+  };
+
+  /*
+    Emulate a "switch - case" construct,
+    instead of relying on `if then else if ...`
+  */
+  /*
+    Usage:
+    ```nix
+    switch-if [
+      if-clause-1
+      ..
+      if-clause-k
+    ] default-out
+    ```
+    where a if-clause has the form `{ cond = b; out = r; }`
+    the first branch such as `b` is true
+  */
+
+  switch-if = c: d: (findFirst (getAttr "cond") { } c).out or d;
+
+  /*
+    Usage:
+    ```nix
+    switch x [
+      simple-clause-1
+      ..
+      simple-clause-k
+    ] default-out
+    ```
+    where a simple-clause has the form `{ case = p; out = r; }`
+    the first branch such as `p x` is true
+    or
+    ```nix
+    switch [ x1 .. xn ] [
+      complex-clause-1
+      ..
+      complex-clause-k
+    ] default-out
+    ```
+    where a complex-clause is either a simple-clause
+    or has the form { cases = [ p1 .. pn ]; out = r; }
+    in which case the first branch such as all `pi x` are true
+
+    if the variables p are not functions,
+    they are converted to a equal p
+    if out is missing the default-out is taken
+  */
+
+  switch =
+    var: clauses: default:
+    with pred;
+    let
+      compare = f: if isFunction f then f else equal f;
+      combine =
+        cl: var:
+        if cl ? case then compare cl.case var else all (equal true) (zipListsWith compare cl.cases var);
+    in
+    switch-if (map (cl: {
+      cond = combine cl var;
+      inherit (cl) out;
+    }) clauses) default;
+}
diff --git a/pkgs/build-support/rocq/extra-lib.nix b/pkgs/build-support/rocq/extra-lib.nix
new file mode 100644
index 000000000000..1f5d96794963
--- /dev/null
+++ b/pkgs/build-support/rocq/extra-lib.nix
@@ -0,0 +1,56 @@
+{ lib }:
+
+lib.recursiveUpdate lib (
+  import ./extra-lib-common.nix { inherit lib; } // {
+
+  /*
+    Override arguments to mkRocqDerivation for a Rocq library.
+
+    This function allows you to easily override arguments to mkRocqDerivation,
+    even when they are not exposed by the Rocq library directly.
+
+    Type: overrideRocqDerivation :: AttrSet -> RocqLibraryDerivation -> RocqLibraryDerivation
+
+    Example:
+
+    ```nix
+    rocqPackages.lib.overrideRocqDerivation
+      {
+        defaultVersion = "9999";
+        release."9999".hash = "sha256-fDoP11rtrIM7+OLdMisv2EF7n/IbGuwFxHiPtg3qCNM=";
+      }
+      rocqPackages.QuickChick;
+    ```
+
+    This example overrides the `defaultVersion` and `release` arguments that
+    are passed to `mkRocqDerivation` in the QuickChick derivation.
+
+    Note that there is a difference between using `.override` on a Rocq
+    library vs this `overrideRocqDerivation` function. `.override` allows you
+    to modify arguments to the derivation itself, for instance by passing
+    different versions of dependencies:
+
+    ```nix
+    rocqPackages.QuickChick.override { ssreflect = my-cool-ssreflect; }
+    ```
+
+    whereas `overrideRocqDerivation` allows you to override arguments to the
+    call to `mkRocqDerivation` in the Rocq library.
+
+    Note that all Rocq libraries in Nixpkgs have a `version` argument for
+    easily using a different version.  So if all you want to do is use a
+    different version, and the derivation for the Rocq library already has
+    support for the version you want, you likely only need to update the
+    `version` argument on the library derivation.  This is done with
+    `.override`:
+
+    ```nix
+    rocqPackages.QuickChick.override { version = "1.4.0"; }
+    ```
+  */
+  overrideRocqDerivation =
+    f: drv:
+    (drv.override (args: {
+      mkRocqDerivation = drv_: (args.mkRocqDerivation drv_).override f;
+    }));
+})
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 1253ebd1f4f8..6c741553b99c 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -2,7 +2,7 @@
 , callPackage, newScope, recurseIntoAttrs, ocamlPackages_4_14
 , fetchpatch, makeWrapper,
 }@args:
-let lib = import ../build-support/coq/extra-lib.nix {inherit (args) lib;}; in
+let lib = import ../build-support/rocq/extra-lib.nix {inherit (args) lib;}; in
 let
   mkRocqPackages' = self: rocq-core:
     let callPackage = self.callPackage; in {
