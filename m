From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] testers.testEqualArrayOrMap: use default.nix and move recurseIntoAttrs into tests.nix
Date: Wed, 19 Feb 2025 00:46:17 +0000
Message-ID: <383214.patch.4e6be8f313fd@nixpkgs.nixlore.dev>
In-Reply-To: <383214@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214/commits/4e6be8f313fd604821162a63902f018037ed6c45
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  2 +-
 pkgs/build-support/testers/test/default.nix   |  2 +-
 .../testers/testEqualArrayOrMap/default.nix   | 41 +++++++++++++++++++
 .../testers/testEqualArrayOrMap/tester.nix    | 41 -------------------
 .../testers/testEqualArrayOrMap/tests.nix     |  9 +++-
 5 files changed, 50 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/build-support/testers/testEqualArrayOrMap/default.nix
 delete mode 100644 pkgs/build-support/testers/testEqualArrayOrMap/tester.nix

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index a0ebc7061488..7686aceddf8a 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -72,7 +72,7 @@
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualArrayOrMap
   # or doc/build-helpers/testers.chapter.md
   # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-  testEqualArrayOrMap = import ./testEqualArrayOrMap/tester.nix { inherit lib stdenvNoCC; };
+  testEqualArrayOrMap = import ./testEqualArrayOrMap { inherit lib stdenvNoCC; };
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
   # or doc/build-helpers/testers.chapter.md
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 2bd3d1247817..b9a815cb81dc 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -357,5 +357,5 @@ lib.recurseIntoAttrs {
       '';
   };
 
-  testEqualArrayOrMap = lib.recurseIntoAttrs (pkgs.callPackages ../testEqualArrayOrMap/tests.nix { });
+  testEqualArrayOrMap = pkgs.callPackages ../testEqualArrayOrMap/tests.nix { };
 }
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/default.nix b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
new file mode 100644
index 000000000000..1ac1bb42b73f
--- /dev/null
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/default.nix
@@ -0,0 +1,41 @@
+# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
+{
+  lib,
+  stdenvNoCC,
+}:
+let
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
+    };
+in
+makeOverridable testEqualArrayOrMap
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
deleted file mode 100644
index 1ac1bb42b73f..000000000000
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-{
-  lib,
-  stdenvNoCC,
-}:
-let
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
