From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] testers.testVersion: Check that `executable` and `parameter` are sugar for `command`
Date: Tue, 23 Apr 2024 15:13:02 +0000
Message-ID: <306307.patch.085ce66e777a@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/085ce66e777a23935a88c6ed7f7447e2785cf098
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/test/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 427288dfe501..b816674a5635 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -212,7 +212,7 @@ lib.recurseIntoAttrs {
   };
 
   testVersion = let
-    inherit (lib.attrsets) concatMapAttrs;
+    inherit (lib.attrsets) concatMapAttrs removeAttrs;
     inherit (testers) testBuildFailure testVersion;
     positiveTests = {
       # Test with default arguments
@@ -236,5 +236,13 @@ lib.recurseIntoAttrs {
     "${n}" = testVersion args;
     "${n}-wrong-version" = testBuildFailure (testVersion (args // { version = "0.incorrect"; }));
     "${n}-wrong-exitCode" = testBuildFailure (testVersion (args // { exitCode = 42; }));
+    "${n}-command" =
+      let pkg = args.package; in
+      if testVersion args ==
+        testVersion (removeAttrs args [ "executable" "parameter" ] // {
+          command = "${args.executable or pkg.meta.mainProgram} ${args.parameter or "--version"}";
+        })
+      then {}
+      else throw "`command` argument not strictly equivalent to `executable parameter`";
   }) positiveTests;
 }
