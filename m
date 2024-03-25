From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] swift: run phases with genericBuild or runPhase
Date: Mon, 25 Mar 2024 23:26:30 +0000
Message-ID: <299045.patch.ae13d302c265@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/ae13d302c265d8d9a908b04554b13550ba5f5c1b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical tools from setup.sh. Don't assume if a phase is a Bash
function or a Bash variable.
---
 .../compilers/swift/compiler/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index cef1358aed73..5a14ffb1c2fe 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -399,9 +399,11 @@ in stdenv.mkDerivation {
       cd $SWIFT_BUILD_ROOT/$1
 
       cmakeDir=$SWIFT_SOURCE_ROOT/''${2-$1}
-      cmakeConfigurePhase
 
-      ninjaBuildPhase
+      phases="configurePhase ''${preBuildPhases[*]-} buildPhase" \
+        configurePhase=cmakeConfigurePhase \
+        buildPhase=ninjaBuildPhase \
+        genericBuild
     }
 
     cmakeFlags="-GNinja"
@@ -583,7 +585,7 @@ in stdenv.mkDerivation {
   checkPhase = ''
     cd $SWIFT_BUILD_ROOT/swift
     checkTarget=check-swift-all
-    ninjaCheckPhase
+    checkPhase=ninjaCheckPhase runPhase checkPhase
     unset checkTarget
   '';
 
@@ -600,20 +602,20 @@ in stdenv.mkDerivation {
     # for private use by Swift only.
     cd $SWIFT_BUILD_ROOT/llvm
     installTargets=install-clang
-    ninjaInstallPhase
+    installPhase=ninjaInstallPhase runPhase installPhase
     unset installTargets
 
     # LLDB is also a private install.
     cd $SWIFT_BUILD_ROOT/lldb
-    ninjaInstallPhase
+    installPhase=ninjaInstallPhase runPhase installPhase
 
     cd $SWIFT_BUILD_ROOT/swift
-    ninjaInstallPhase
+    installPhase=ninjaInstallPhase runPhase installPhase
 
     ${lib.optionalString stdenv.isDarwin ''
     cd $SWIFT_BUILD_ROOT/swift-concurrency-backdeploy
     installTargets=install-back-deployment
-    ninjaInstallPhase
+    installPhase=ninjaInstallPhase runPhase installPhase
     unset installTargets
     ''}
 
