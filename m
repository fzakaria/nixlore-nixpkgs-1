From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] testers.testBuildFailure': inline let expression
Date: Wed, 19 Feb 2025 23:57:46 +0000
Message-ID: <383511.patch.33c162c09027@nixpkgs.nixlore.dev>
In-Reply-To: <383511@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511/commits/33c162c0902736cd8911485438dfbb0abec8d481
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/testBuildFailurePrime/default.nix | 52 +++++++++----------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/pkgs/build-support/testers/testBuildFailurePrime/default.nix b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
index a85b7ca1068d..260ab5c0c5eb 100644
--- a/pkgs/build-support/testers/testBuildFailurePrime/default.nix
+++ b/pkgs/build-support/testers/testBuildFailurePrime/default.nix
@@ -3,37 +3,35 @@
   stdenvNoCC,
   testers,
 }:
-let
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
-    stdenvNoCC.mkDerivation (finalAttrs: {
-      __structuredAttrs = true;
-      strictDeps = true;
+# See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
+# or doc/build-helpers/testers.chapter.md
+lib.makeOverridable (
+  {
+    drv,
+    name ? "testBuildFailure-${drv.name}",
+    expectedBuilderExitCode ? 1,
+    expectedBuilderLogEntries ? [ ],
+    script ? "",
+  }:
+  stdenvNoCC.mkDerivation (finalAttrs: {
+    __structuredAttrs = true;
+    strictDeps = true;
 
-      inherit name;
+    inherit name;
 
-      nativeBuildInputs = [ finalAttrs.failed ];
+    nativeBuildInputs = [ finalAttrs.failed ];
 
-      failed = testers.testBuildFailure drv;
+    failed = testers.testBuildFailure drv;
 
-      inherit expectedBuilderExitCode expectedBuilderLogEntries;
+    inherit expectedBuilderExitCode expectedBuilderLogEntries;
 
-      inherit script;
+    inherit script;
 
-      buildCommandPath = ./build-command.sh;
+    buildCommandPath = ./build-command.sh;
 
-      meta = {
-        description = "A wrapper around testers.testBuildFailure to simplify common use cases";
-        maintainers = [ lib.maintainers.connorbaker ];
-      };
-    });
-in
-lib.makeOverridable testBuildFailure'
+    meta = {
+      description = "A wrapper around testers.testBuildFailure to simplify common use cases";
+      maintainers = [ lib.maintainers.connorbaker ];
+    };
+  })
+)
