From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests.testers.testBuildFailure: test with `structuredAttrs`
Date: Mon, 06 Jan 2025 03:52:44 +0000
Message-ID: <371337.patch.68be5bbbde1f@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337/commits/68be5bbbde1f79543d0d4d3a8128b673b07865c3
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/test/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 2a7c6a1d6b41..b0f2b4c1d391 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -22,6 +22,15 @@ let
     label = "test";
   };
 
+  overrideStructuredAttrs =
+    enable: drv:
+    drv.overrideAttrs (old: {
+      failed = old.failed.overrideAttrs (oldFailed: {
+        name = oldFailed.name + "${lib.optionalString (!enable) "-no"}-structuredAttrs";
+        __structuredAttrs = enable;
+      });
+    });
+
 in
 lib.recurseIntoAttrs {
   lycheeLinkCheck = lib.recurseIntoAttrs pkgs.lychee.tests;
@@ -93,7 +102,7 @@ lib.recurseIntoAttrs {
     }
   );
 
-  testBuildFailure = lib.recurseIntoAttrs {
+  testBuildFailure = lib.recurseIntoAttrs rec {
     happy =
       runCommand "testBuildFailure-happy"
         {
@@ -123,6 +132,8 @@ lib.recurseIntoAttrs {
           touch $out
         '';
 
+    happyStructuredAttrs = overrideStructuredAttrs true happy;
+
     helloDoesNotFail =
       runCommand "testBuildFailure-helloDoesNotFail"
         {
@@ -169,6 +180,8 @@ lib.recurseIntoAttrs {
           touch $out
         '';
 
+    multiOutputStructuredAttrs = overrideStructuredAttrs true multiOutput;
+
     sideEffects =
       runCommand "testBuildFailure-sideEffects"
         {
@@ -203,6 +216,8 @@ lib.recurseIntoAttrs {
 
           touch $out
         '';
+
+    sideEffectStructuredAttrs = overrideStructuredAttrs true sideEffects;
   };
 
   testEqualContents = lib.recurseIntoAttrs {
