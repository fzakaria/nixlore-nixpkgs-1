From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] testers.testVersion: Automagically derive negative tests for incorrect `version` and `exitCode`
Date: Tue, 23 Apr 2024 15:13:01 +0000
Message-ID: <306307.patch.1b12cc31bde3@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/1b12cc31bde3da0d2b6b213b7be679e2f91b02d6
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/test/default.nix | 42 ++++++++++++---------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 26b33033685a..427288dfe501 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -211,22 +211,30 @@ lib.recurseIntoAttrs {
       '';
   };
 
-  testVersion = let inherit (testers) testVersion; in {
-    # Test with default arguments
-    hello = testVersion { package = pkgs.hello; };
-
-    # Test non-default arguments
-    cat = testVersion {
-      package = pkgs.coreutils;
-      executable = "cat"; # must pet
+  testVersion = let
+    inherit (lib.attrsets) concatMapAttrs;
+    inherit (testers) testBuildFailure testVersion;
+    positiveTests = {
+      # Test with default arguments
+      hello = { package = pkgs.hello; };
+
+      # Test non-default arguments
+      cat = {
+        package = pkgs.coreutils;
+        executable = "cat"; # must pet
+      };
+      ffmpeg = {
+        package = pkgs.ffmpeg;
+        parameter = "-version";
+      };
+      mlterm = {
+        package = pkgs.mlterm;
+        exitCode = 1;
+      };
     };
-    ffmpeg = testVersion {
-      package = pkgs.ffmpeg;
-      parameter = "-version";
-    };
-    mlterm = testVersion {
-      package = pkgs.mlterm;
-      exitCode = 1;
-    };
-  };
+  in concatMapAttrs (n: args: {
+    "${n}" = testVersion args;
+    "${n}-wrong-version" = testBuildFailure (testVersion (args // { version = "0.incorrect"; }));
+    "${n}-wrong-exitCode" = testBuildFailure (testVersion (args // { exitCode = 42; }));
+  }) positiveTests;
 }
