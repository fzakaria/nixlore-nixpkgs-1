From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] testers.testBuildFailure': replace import with callPackage
Date: Wed, 19 Feb 2025 23:57:45 +0000
Message-ID: <383511.patch.d2a0e52d0979@nixpkgs.nixlore.dev>
In-Reply-To: <383511@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511/commits/d2a0e52d0979127183f90d067aa87825178c35c4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  3 +--
 .../testers/testBuildFailurePrime/default.nix | 20 ++++++-------------
 2 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 4e0be62cc886..9934e84d7b5e 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -36,8 +36,7 @@
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
   # or doc/build-helpers/testers.chapter.md
-  # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
-  testBuildFailure' = import ./testBuildFailurePrime { inherit lib stdenvNoCC testers; };
+  testBuildFailure' = callPackage ./testBuildFailurePrime { };
 
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testEqualDerivation
   # or doc/build-helpers/testers.chapter.md
diff --git a/pkgs/build-support/testers/testBuildFailurePrime/default.nix b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
index 8b28e19dd1d7..a85b7ca1068d 100644
--- a/pkgs/build-support/testers/testBuildFailurePrime/default.nix
+++ b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
@@ -1,14 +1,9 @@
-# NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
 {
   lib,
   stdenvNoCC,
   testers,
 }:
 let
-  inherit (lib) maintainers;
-  inherit (lib.customisation) makeOverridable;
-  inherit (testers) testBuildFailure;
-
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
   # or doc/build-helpers/testers.chapter.md
   testBuildFailure' =
@@ -19,18 +14,15 @@ let
       expectedBuilderLogEntries ? [ ],
       script ? "",
     }:
-    let
-      failed = testBuildFailure drv;
-    in
-    stdenvNoCC.mkDerivation {
+    stdenvNoCC.mkDerivation (finalAttrs: {
       __structuredAttrs = true;
       strictDeps = true;
 
       inherit name;
 
-      nativeBuildInputs = [ failed ];
+      nativeBuildInputs = [ finalAttrs.failed ];
 
-      inherit failed;
+      failed = testers.testBuildFailure drv;
 
       inherit expectedBuilderExitCode expectedBuilderLogEntries;
 
@@ -40,8 +32,8 @@ let
 
       meta = {
         description = "A wrapper around testers.testBuildFailure to simplify common use cases";
-        maintainers = [ maintainers.connorbaker ];
+        maintainers = [ lib.maintainers.connorbaker ];
       };
-    };
+    });
 in
-makeOverridable testBuildFailure'
+lib.makeOverridable testBuildFailure'
