From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] tests.testers.shellcheck: avoid `lib.fileset`
Date: Wed, 01 Jan 2025 15:17:23 +0000
Message-ID: <369977.patch.594f570a13c5@nixpkgs.nixlore.dev>
In-Reply-To: <369977@nixpkgs.nixlore.dev>
References: <369977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369977/commits/594f570a13c5e040fe04d28f500a96213b2c8fa3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44475aafe3c1f67f7a1f304632c9271c61589a02)
---
 pkgs/build-support/testers/shellcheck/example.sh     |  3 ---
 pkgs/build-support/testers/shellcheck/src/example.sh |  3 +++
 pkgs/build-support/testers/shellcheck/tester.nix     | 11 ++++++-----
 pkgs/build-support/testers/shellcheck/tests.nix      | 12 ++----------
 4 files changed, 11 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/build-support/testers/shellcheck/example.sh
 create mode 100644 pkgs/build-support/testers/shellcheck/src/example.sh

diff --git a/pkgs/build-support/testers/shellcheck/example.sh b/pkgs/build-support/testers/shellcheck/example.sh
deleted file mode 100644
index 7e89bf37d3cc..000000000000
--- a/pkgs/build-support/testers/shellcheck/example.sh
+++ /dev/null
@@ -1,3 +0,0 @@
-#!/usr/bin/env bash
-
-echo $@
diff --git a/pkgs/build-support/testers/shellcheck/src/example.sh b/pkgs/build-support/testers/shellcheck/src/example.sh
new file mode 100644
index 000000000000..7e89bf37d3cc
--- /dev/null
+++ b/pkgs/build-support/testers/shellcheck/src/example.sh
@@ -0,0 +1,3 @@
+#!/usr/bin/env bash
+
+echo $@
diff --git a/pkgs/build-support/testers/shellcheck/tester.nix b/pkgs/build-support/testers/shellcheck/tester.nix
index 131a64a85157..caa4f51f9927 100644
--- a/pkgs/build-support/testers/shellcheck/tester.nix
+++ b/pkgs/build-support/testers/shellcheck/tester.nix
@@ -2,6 +2,7 @@
 {
   lib,
   stdenv,
+  runCommand,
   shellcheck,
 }:
 
@@ -10,7 +11,7 @@
 # Tests: ./tests.nix
 { src }:
 let
-  inherit (lib) fileset pathType isPath;
+  inherit (lib) pathType isPath;
 in
 stdenv.mkDerivation {
   name = "run-shellcheck";
@@ -18,10 +19,10 @@ stdenv.mkDerivation {
     if
       isPath src && pathType src == "regular" # note that for strings this would have been IFD, which we prefer to avoid
     then
-      fileset.toSource {
-        root = dirOf src;
-        fileset = src;
-      }
+      runCommand "testers-shellcheck-src" { } ''
+        mkdir $out
+        cp ${src} $out
+      ''
     else
       src;
   nativeBuildInputs = [ shellcheck ];
diff --git a/pkgs/build-support/testers/shellcheck/tests.nix b/pkgs/build-support/testers/shellcheck/tests.nix
index 0128670dbe70..4a9ebdf9ffb1 100644
--- a/pkgs/build-support/testers/shellcheck/tests.nix
+++ b/pkgs/build-support/testers/shellcheck/tests.nix
@@ -6,9 +6,6 @@
   testers,
   runCommand,
 }:
-let
-  inherit (lib) fileset;
-in
 lib.recurseIntoAttrs {
 
   example-dir =
@@ -16,12 +13,7 @@ lib.recurseIntoAttrs {
       {
         failure = testers.testBuildFailure (
           testers.shellcheck {
-            src = fileset.toSource {
-              root = ./.;
-              fileset = fileset.unions [
-                ./example.sh
-              ];
-            };
+            src = ./src;
           }
         );
       }
@@ -37,7 +29,7 @@ lib.recurseIntoAttrs {
       {
         failure = testers.testBuildFailure (
           testers.shellcheck {
-            src = ./example.sh;
+            src = ./src/example.sh;
           }
         );
       }
