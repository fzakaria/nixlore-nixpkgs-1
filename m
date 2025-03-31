From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sbcl: dont define pre/post<phase> in deriv
Date: Mon, 31 Mar 2025 02:27:05 +0000
Message-ID: <394767.patch.f232dc594f10@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767/commits/f232dc594f10b5337fc5ee2be60f54095a422b8c
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leave these blank for users to override if desired.
---
 pkgs/development/compilers/sbcl/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index ffc34f8f90d2..9973cc3fc7c6 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -9,6 +9,7 @@
   strace,
   texinfo,
   which,
+  writableTmpDirAsHomeHook,
   writeText,
   zstd,
   version,
@@ -97,6 +98,7 @@ stdenv.mkDerivation (self: {
     ++ lib.optionals self.doCheck (
       [
         which
+        writableTmpDirAsHomeHook
       ]
       ++ lib.optionals (builtins.elem stdenv.system strace.meta.platforms) [
         strace
@@ -171,7 +173,8 @@ stdenv.mkDerivation (self: {
         ./dynamic-space-size-envvar-2.5.2-feature.patch
         ./dynamic-space-size-envvar-2.5.2-tests.patch
       ];
-  postPatch =
+
+  sbclPatchPhase =
     lib.optionalString (self.disabledTestFiles != [ ]) ''
       (cd tests ; rm -f ${lib.concatStringsSep " " self.disabledTestFiles})
     ''
@@ -200,11 +203,7 @@ stdenv.mkDerivation (self: {
       fi
     '';
 
-  preBuild = ''
-    export INSTALL_ROOT=$out
-    mkdir -p test-home
-    export HOME=$PWD/test-home
-  '';
+  preConfigurePhases = "sbclPatchPhase";
 
   enableFeatures =
     assert lib.assertMsg (
@@ -241,6 +240,7 @@ stdenv.mkDerivation (self: {
   buildPhase = ''
     runHook preBuild
 
+    export INSTALL_ROOT=$out
     sh make.sh ${lib.concatStringsSep " " self.buildArgs}
     (cd doc/manual ; make info)
 
@@ -266,7 +266,7 @@ stdenv.mkDerivation (self: {
     ''
       runHook preInstall
 
-      INSTALL_ROOT=$out sh install.sh
+      sh install.sh
 
     ''
     + lib.optionalString (!self.purgeNixReferences) ''
