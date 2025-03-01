From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.srcOnly: Use zlib instead of glibc
Date: Sat, 01 Mar 2025 21:47:41 +0000
Message-ID: <386225.patch.d93bb6f46ab4@nixpkgs.nixlore.dev>
In-Reply-To: <386225@nixpkgs.nixlore.dev>
References: <386225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386225/commits/d93bb6f46ab4e33732f403a4f0aaff45ac020237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the test more portable, as glibc does not evaluate on
all platforms.
Unfortunately the test fails on darwin for an unrelated reason.
__impureHostDeps values were duplicated.
---
 pkgs/build-support/src-only/tests.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/src-only/tests.nix b/pkgs/build-support/src-only/tests.nix
index 51f5b4c96181..d00a2060703e 100644
--- a/pkgs/build-support/src-only/tests.nix
+++ b/pkgs/build-support/src-only/tests.nix
@@ -3,18 +3,18 @@
   srcOnly,
   hello,
   emptyDirectory,
-  glibc,
+  zlib,
   stdenv,
   testers,
 }:
 
 let
   emptySrc = srcOnly emptyDirectory;
-  glibcSrc = srcOnly glibc;
+  zlibSrc = srcOnly zlib;
 
   # It can be invoked in a number of ways. Let's make sure they're equivalent.
-  glibcSrcDrvAttrs = srcOnly glibc.drvAttrs;
-  # glibcSrcFreeform = # ???;
+  zlibSrcDrvAttrs = srcOnly zlib.drvAttrs;
+  # zlibSrcFreeform = # ???;
   helloSrc = srcOnly hello;
   helloSrcDrvAttrs = srcOnly hello.drvAttrs;
 
@@ -48,11 +48,11 @@ in
 runCommand "srcOnly-tests"
   {
     moreTests = [
-      (testers.testEqualDerivation "glibcSrcDrvAttrs == glibcSrc" glibcSrcDrvAttrs glibcSrc)
+      (testers.testEqualDerivation "zlibSrcDrvAttrs == zlibSrc" zlibSrcDrvAttrs zlibSrc)
       # (testers.testEqualDerivation
-      #   "glibcSrcFreeform == glibcSrc"
-      #   glibcSrcFreeform
-      #   glibcSrc)
+      #   "zlibSrcFreeform == zlibSrc"
+      #   zlibSrcFreeform
+      #   zlibSrc)
       (testers.testEqualDerivation "helloSrcDrvAttrs == helloSrc" helloSrcDrvAttrs helloSrc)
       (testers.testEqualDerivation "helloDrvSimpleSrcFreeform == helloDrvSimpleSrc"
         helloDrvSimpleSrcFreeform
@@ -67,9 +67,9 @@ runCommand "srcOnly-tests"
       exit 1
     fi
 
-    # Test that glibcSrc is not empty
-    if [ -z "$(ls -A ${glibcSrc})" ]; then
-      echo "glibcSrc is empty"
+    # Test that zlibSrc is not empty
+    if [ -z "$(ls -A ${zlibSrc})" ]; then
+      echo "zlibSrc is empty"
       exit 1
     fi
 
