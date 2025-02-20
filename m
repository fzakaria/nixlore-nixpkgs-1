From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] tests.testers.testBuildFailure': add negative tests for exit code check and log check
Date: Thu, 20 Feb 2025 00:10:22 +0000
Message-ID: <383516.patch.f93587f28b5e@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/f93587f28b5e617a4759fbefe714f6f2ddd0230c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/testBuildFailurePrime/tests.nix   | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/build-support/testers/testBuildFailurePrime/tests.nix b/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
index 9ba65387ae8b..1f1adadccb32 100644
--- a/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
+++ b/pkgs/build-support/testers/testBuildFailurePrime/tests.nix
@@ -114,6 +114,34 @@ let
     };
 
     sideEffectsStructuredAttrs = overrideStructuredAttrs true final.sideEffects;
+
+    exitCodeNegativeTest = testers.testBuildFailure' {
+      drv = testers.testBuildFailure' {
+        drv = runCommand "exit-code" { } "exit 3";
+        # Default expected exit code is 1
+      };
+      expectedBuilderLogEntries = [
+        "ERROR: testBuilderExitCode: original builder produced exit code 3 but was expected to produce 1"
+      ];
+    };
+
+    exitCodeNegativeTestStructuredAttrs = overrideStructuredAttrs true final.exitCodeNegativeTest;
+
+    logNegativeTest = testers.testBuildFailure' {
+      drv = testers.testBuildFailure' {
+        drv = runCommand "exit-code" { } ''
+          nixLog "apples"
+          exit 3
+        '';
+        expectedBuilderExitCode = 3;
+        expectedBuilderLogEntries = [ "bees" ];
+      };
+      expectedBuilderLogEntries = [
+        "ERROR: testBuilderLogEntries: original builder log does not contain 'bees'"
+      ];
+    };
+
+    logNegativeTestStructuredAttrs = overrideStructuredAttrs true final.logNegativeTest;
   };
 in
 final
