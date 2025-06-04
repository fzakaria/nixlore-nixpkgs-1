From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos: Add meta.tests
Date: Wed, 04 Jun 2025 12:55:45 +0000
Message-ID: <413892.patch.89d96c582825@nixpkgs.nixlore.dev>
In-Reply-To: <413892@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892/commits/89d96c5828255fe7ebfbab42cb752a48703f1397
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides the needed infrastructure to make tooling like ofborg
build the relevant tests, given a set of changed files.

Having mandatory CI for modules is not just crucial for DX, but also
prerequisite to test-driven expansion of NixOS use cases, such as
alternate base module sets. (minimal module list and similar ideas)
---
 maintainers/nixos-tests-for-files.nix         |  25 ++++
 nixos/modules/misc/meta.nix                   | 115 +++++++++++++++++-
 .../modules/services/databases/postgresql.nix |   5 +
 nixos/modules/virtualisation/qemu-vm.nix      |  11 ++
 4 files changed, 154 insertions(+), 2 deletions(-)
 create mode 100644 maintainers/nixos-tests-for-files.nix

diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix
new file mode 100644
index 000000000000..da585853b68b
--- /dev/null
+++ b/maintainers/nixos-tests-for-files.nix
@@ -0,0 +1,25 @@
+/**
+  Returns a list of tests for a given list of NixOS module files (and/or other files which will be ignored).
+
+  A more detailed structure than a list is available in the `meta.tests` option value.
+
+  Example:
+    nix-build maintainers/nixos-tests-for-files.nix --arg files '[ nixos/modules/services/databases/postgresql.nix ]'
+*/
+{
+  files,
+  system ? builtins.currentSystem,
+}:
+
+let
+  pkgs = import ../. {
+    config = { };
+    overlays = [ ];
+    inherit system;
+  };
+  sample = pkgs.nixos {
+    imports = [ ../nixos/modules/virtualisation/qemu-vm.nix ];
+  };
+in
+# See nixos/modules/misc/meta.nix or :doc on an evaluated NixOS
+sample.config.meta.tests.filterForNixBuild files
diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 1e75a84452f8..8fc1435cfddd 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -1,5 +1,7 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 let
+  inherit (lib.filesystem) resolveDefaultNix;
+
   maintainer = lib.mkOptionType {
     name = "maintainer";
     check = email: lib.elem email (lib.attrValues lib.maintainers);
@@ -39,6 +41,67 @@ let
     #   { file = "module location"; value = <path/to/doc.xml>; }
     merge = loc: defs: defs;
   };
+
+  /**
+    Custom type for `meta.tests` option.
+  */
+  testsType = lib.mkOptionType {
+    name = "tests";
+    check = lib.isFunction;
+    merge = _loc: defs: rec {
+      byModulePath =
+        lib.zipAttrsWith
+          (
+            _fileName: values:
+            # These are per file, so we don't need to merge definitions.
+            # We could, but it's not implemented yet.
+            assert (lib.length values == 1);
+            lib.head values { inherit (pkgs) nixosTests; }
+          )
+          (
+            map (
+              { file, value, ... }:
+              {
+                "${toString file}" = value;
+              }
+            ) defs
+          );
+      /**
+        Given a list of file names, return a nested attribute set of tests to run, in an efficient lexicographic order.
+      */
+      filter =
+        paths:
+        let
+          pathSet = lib.genAttrs (map toString paths) (_path: null);
+          relevant = builtins.intersectAttrs pathSet byModulePath;
+
+          # Optimize evaluation order by sorting by test name. This way, even
+          # if multiple files reference the same tests, and if you split
+          # evaluation, you can likely resume from a given point in the nested
+          # attrset without encountering already evaluated tests again. (or
+          # split work across multiple processes)
+          /**
+            An attrset structure of <testName>.<fileName> = derivation;
+          */
+          transposed = lib.zipAttrsWith (_k: lib.mergeAttrsList) (
+            lib.mapAttrsToList (fileName: values: lib.mapAttrs (k: v: { "${fileName}" = v; }) values) relevant
+          );
+
+        in
+        transposed;
+
+      /**
+        Given a list of file names, return a list of test derivations for `nix-build`.
+
+        This is like `filter`, but solves the problem that `nix-build` ignores attributes with `.` in their names.
+      */
+      filterForNixBuild =
+        paths:
+        # Two calls to `attrValues` because we have exactly two layers to flatten.
+        lib.concatMap lib.attrValues (lib.attrValues (filter paths));
+    };
+  };
+
 in
 
 {
@@ -81,8 +144,56 @@ in
         '';
       };
 
+      tests = lib.mkOption {
+        type = testsType;
+        description = ''
+          Tests for particular modules.
+
+          Definitions are tied to the location of the module, so the definition syntax is distinct from the option value format.
+
+          For example, this definition:
+          ```nix
+          # module.nix
+          {
+            meta.tests =
+              { nixosTests }:
+              {
+                inherit (nixosTests) foo;
+              };
+          }
+          ```
+
+          ... produces the option value:
+
+          ```nix
+          { nixosTests }:
+          {
+            byPath = {
+              "/path/to/module.nix" = {
+                foo = nixosTests.foo;
+              };
+              # ...
+            };
+            filter = paths: { ... };
+            filterForNixBuild = paths: [ ... ];
+          }
+          ```
+
+          The filter functions have `nix repl` `:doc` documentation.
+
+          This can be used for tooling to figure out which tests are relevant, given a set of changed files.
+        '';
+      };
     };
   };
 
-  meta.maintainers = lib.singleton lib.maintainers.pierron;
+  config.meta = {
+    # Make the option value valid even if not loaded into e.g. a NixOS with real definitions.
+    tests = _: { };
+  };
+
+  meta.maintainers = [
+    lib.maintainers.pierron
+    lib.maintainers.roberth
+  ];
 }
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index aa844ada5e3e..118676cf131f 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -944,4 +944,9 @@ in
 
   meta.doc = ./postgresql.md;
   meta.maintainers = pkgs.postgresql.meta.maintainers;
+  meta.tests =
+    { nixosTests }:
+    {
+      inherit (nixosTests) postgresql;
+    };
 }
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 02f653922c34..47594e9f00dc 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1472,4 +1472,15 @@ in
 
   # uses types of services/x11/xserver.nix
   meta.buildDocsInSandbox = false;
+
+  meta.tests =
+    { nixosTests }:
+    {
+      inherit (nixosTests)
+        qemu-vm-restrictnetwork
+        qemu-vm-volatile-root
+        qemu-vm-external-disk-image
+        qemu-vm-store
+        ;
+    };
 }
