From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] testers.testBuildFailure': use default.nix and move recurseIntoAttrs into tests.nix
Date: Wed, 19 Feb 2025 23:57:43 +0000
Message-ID: <383511.patch.25833baaa455@nixpkgs.nixlore.dev>
In-Reply-To: <383511@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511/commits/25833baaa4556f09f30a63b7ddbebfe6a8dfffd1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  2 +-
 .../testers/testBuildFailurePrime/default.nix | 47 +++++++++++++++++++
 .../testers/testBuildFailurePrime/tester.nix  | 47 -------------------
 .../testers/testBuildFailurePrime/tests.nix   |  4 +-
 4 files changed, 51 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/build-support/testers/testBuildFailurePrime/default.nix
 delete mode 100644 pkgs/build-support/testers/testBuildFailurePrime/tester.nix

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 0fcbeff9f0d0..4e0be62cc886 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -37,7 +37,7 @@
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
   # or doc/build-helpers/testers.chapter.md
   # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-  testBuildFailure' = import ./testBuildFailurePrime/tester.nix { inherit lib stdenvNoCC testers; };
+  testBuildFailure' = import ./testBuildFailurePrime { inherit lib stdenvNoCC testers; };
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualDerivation
   # or doc/build-helpers/testers.chapter.md
diff --git a/pkgs/build-support/testers/testBuildFailurePrime/default.nix b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
new file mode 100644
index 000000000000..8b28e19dd1d7
--- /dev/null
+++ b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
@@ -0,0 +1,47 @@
+# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
+{
+  lib,
+  stdenvNoCC,
+  testers,
+}:
+let
+  inherit (lib) maintainers;
+  inherit (lib.customisation) makeOverridable;
+  inherit (testers) testBuildFailure;
+
+  # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
+  # or doc/build-helpers/testers.chapter.md
+  testBuildFailure' =
+    {
+      drv,
+      name ? "testBuildFailure-${drv.name}",
+      expectedBuilderExitCode ? 1,
+      expectedBuilderLogEntries ? [ ],
+      script ? "",
+    }:
+    let
+      failed = testBuildFailure drv;
+    in
+    stdenvNoCC.mkDerivation {
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      inherit name;
+
+      nativeBuildInputs = [ failed ];
+
+      inherit failed;
+
+      inherit expectedBuilderExitCode expectedBuilderLogEntries;
+
+      inherit script;
+
+      buildCommandPath = ./build-command.sh;
+
+      meta = {
+        description = "A wrapper around testers.testBuildFailure to simplify common use cases";
+        maintainers = [ maintainers.connorbaker ];
+      };
+    };
+in
+makeOverridable testBuildFailure'
diff --git a/pkgs/build-support/testers/testBuildFailurePrime/tester.nix b/pkgs/build-support/testers/testBuildFailurePrime/tester.nix
deleted file mode 100644
index 8b28e19dd1d7..000000000000
--- a/pkgs/build-support/testers/testBuildFailurePrime/tester.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-{
-  lib,
-  stdenvNoCC,
-  testers,
-}:
-let
-  inherit (lib) maintainers;
-  inherit (lib.customisation) makeOverridable;
-  inherit (testers) testBuildFailure;
-
-  # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
-  # or doc/build-helpers/testers.chapter.md
-  testBuildFailure' =
-    {
-      drv,
-      name ? "testBuildFailure-${drv.name}",
-      expectedBuilderExitCode ? 1,
-      expectedBuilderLogEntries ? [ ],
-      script ? "",
-    }:
-    let
-      failed = testBuildFailure drv;
-    in
-    stdenvNoCC.mkDerivation {
-      __structuredAttrs = true;
-      strictDeps = true;
-
-      inherit name;
-
-      nativeBuildInputs = [ failed ];
-
-      inherit failed;
-
-      inherit expectedBuilderExitCode expectedBuilderLogEntries;
-
-      inherit script;
-
-      buildCommandPath = ./build-command.sh;
-
-      meta = {
-        description = "A wrapper around testers.testBuildFailure to simplify common use cases";
-        maintainers = [ maintainers.connorbaker ];
-      };
-    };
-in
-makeOverridable testBuildFailure'
diff --git a/pkgs/build-support/testers/testBuildFailurePrime/tests.nix b/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
index 1f1adadccb32..2664f752cd89 100644
--- a/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
+++ b/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
@@ -1,12 +1,14 @@
 {
   emptyDirectory,
   hello,
+  lib,
   overrideStructuredAttrs,
   runCommand,
   stdenvNoCC,
   testers,
 }:
 let
+  inherit (lib.attrsets) recurseIntoAttrs;
   final = {
     # NOTE: This example is used in the docs.
     # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
@@ -144,4 +146,4 @@ let
     logNegativeTestStructuredAttrs = overrideStructuredAttrs true final.logNegativeTest;
   };
 in
-final
+recurseIntoAttrs final
