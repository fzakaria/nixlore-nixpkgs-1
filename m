From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] testers.testEqualArrayOrMap: use default.nix and move recurseIntoAttrs into tests.nix
Date: Thu, 20 Feb 2025 00:10:28 +0000
Message-ID: <383516.patch.f04ae03224b3@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/f04ae03224b3cbc40719fa08ec908879c20cef9a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  2 +-
 pkgs/build-support/testers/test/default.nix   |  2 +-
 .../testers/testEqualArrayOrMap/default.nix   | 47 +++++++++++++++++++
 .../testers/testEqualArrayOrMap/tester.nix    | 47 -------------------
 .../testers/testEqualArrayOrMap/tests.nix     |  9 +++-
 5 files changed, 56 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/build-support/testers/testEqualArrayOrMap/default.nix
 delete mode 100644 pkgs/build-support/testers/testEqualArrayOrMap/tester.nix

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 453c66626fd0..91bfdc0f137a 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -68,7 +68,7 @@
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualArrayOrMap
   # or doc/build-helpers/testers.chapter.md
   # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-  testEqualArrayOrMap = import ./testEqualArrayOrMap/tester.nix { inherit lib stdenvNoCC; };
+  testEqualArrayOrMap = import ./testEqualArrayOrMap { inherit lib stdenvNoCC; };
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
   # or doc/build-helpers/testers.chapter.md
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 2c7f36bea0c2..94ca50ea76cb 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -353,5 +353,5 @@ lib.recurseIntoAttrs {
       '';
   };
 
-  testEqualArrayOrMap = lib.recurseIntoAttrs (pkgs.callPackages ../testEqualArrayOrMap/tests.nix { });
+  testEqualArrayOrMap = pkgs.callPackages ../testEqualArrayOrMap/tests.nix { };
 }
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/default.nix b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
new file mode 100644
index 000000000000..76df1189c726
--- /dev/null
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
@@ -0,0 +1,47 @@
+# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
+{
+  lib,
+  stdenvNoCC,
+}:
+let
+  inherit (lib) maintainers;
+  inherit (lib.asserts) assertMsg;
+  inherit (lib.customisation) makeOverridable;
+
+  testEqualArrayOrMap =
+    {
+      name,
+      valuesArray ? null,
+      valuesMap ? null,
+      expectedArray ? null,
+      expectedMap ? null,
+      script,
+    }:
+    assert assertMsg (
+      expectedArray != null || expectedMap != null
+    ) "testEqualArrayOrMap: at least one of 'expectedArray' or 'expectedMap' must be provided";
+    stdenvNoCC.mkDerivation {
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      inherit name;
+
+      nativeBuildInputs = [
+        ./assert-equal-array.sh
+        ./assert-equal-map.sh
+      ];
+
+      inherit valuesArray valuesMap;
+      inherit expectedArray expectedMap;
+
+      inherit script;
+
+      buildCommandPath = ./build-command.sh;
+
+      meta = {
+        description = "Tests for equality of bash arrays (including associative arrays)";
+        maintainers = [ maintainers.connorbaker ];
+      };
+    };
+in
+makeOverridable testEqualArrayOrMap
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
deleted file mode 100644
index 76df1189c726..000000000000
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-{
-  lib,
-  stdenvNoCC,
-}:
-let
-  inherit (lib) maintainers;
-  inherit (lib.asserts) assertMsg;
-  inherit (lib.customisation) makeOverridable;
-
-  testEqualArrayOrMap =
-    {
-      name,
-      valuesArray ? null,
-      valuesMap ? null,
-      expectedArray ? null,
-      expectedMap ? null,
-      script,
-    }:
-    assert assertMsg (
-      expectedArray != null || expectedMap != null
-    ) "testEqualArrayOrMap: at least one of 'expectedArray' or 'expectedMap' must be provided";
-    stdenvNoCC.mkDerivation {
-      __structuredAttrs = true;
-      strictDeps = true;
-
-      inherit name;
-
-      nativeBuildInputs = [
-        ./assert-equal-array.sh
-        ./assert-equal-map.sh
-      ];
-
-      inherit valuesArray valuesMap;
-      inherit expectedArray expectedMap;
-
-      inherit script;
-
-      buildCommandPath = ./build-command.sh;
-
-      meta = {
-        description = "Tests for equality of bash arrays (including associative arrays)";
-        maintainers = [ maintainers.connorbaker ];
-      };
-    };
-in
-makeOverridable testEqualArrayOrMap
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tests.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tests.nix
index bcb2a176a424..2202c8ab82d8 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tests.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/tests.nix
@@ -2,8 +2,13 @@
 # `testers.testBuildFailure`. This is due to the fact that `testers.testBuildFailure` modifies the derivation such that
 # it produces an output containing the exit code, logs, and other things. Since `testers.runCommand` expects the empty
 # derivation, it produces a hash mismatch.
-{ runCommand, testers, ... }:
+{
+  lib,
+  runCommand,
+  testers,
+}:
 let
+  inherit (lib.attrsets) recurseIntoAttrs;
   inherit (testers) testEqualArrayOrMap testBuildFailure;
   concatValuesArrayToActualArray = ''
     nixLog "appending all values in valuesArray to actualArray"
@@ -18,7 +23,7 @@ let
     done
   '';
 in
-{
+recurseIntoAttrs {
   # NOTE: This particular test is used in the docs:
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualArrayOrMap
   # or doc/build-helpers/testers.chapter.md
