From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cc-wrapper: use writeScript instead of builtins.toFile
Date: Fri, 01 Dec 2023 01:52:58 +0000
Message-ID: <271339.patch.ac7b474007f8@nixpkgs.nixlore.dev>
In-Reply-To: <271339@nixpkgs.nixlore.dev>
References: <271339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271339/commits/ac7b474007f8a7bdfdc3cdbc23cd7c29451ec4d0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.nix | 3 ++-
 pkgs/build-support/cc-wrapper/default.nix    | 3 ++-
 pkgs/stdenv/darwin/default.nix               | 4 ++--
 pkgs/stdenv/freebsd/default.nix              | 1 +
 pkgs/stdenv/linux/default.nix                | 3 ++-
 pkgs/stdenv/native/default.nix               | 6 ++++++
 pkgs/stdenv/nix/default.nix                  | 2 +-
 7 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.nix b/pkgs/build-support/cc-wrapper/cc-wrapper.nix
index 35194b7a4757..246174d34c21 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.nix
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.nix
@@ -1,8 +1,9 @@
 { lib
 , stdenv
+, writeScript
 }:
 
-builtins.toFile "cc-wrapper.sh" ''
+writeScript "cc-wrapper.sh" ''
 #! @shell@
 set -eu -o pipefail +o posix
 shopt -s nullglob
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3ef0b8a06cc4..13fa88433096 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -8,6 +8,7 @@
 { name ? ""
 , lib
 , stdenvNoCC
+, writeScript
 , cc ? null, libc ? null, bintools, coreutils ? null, shell ? stdenvNoCC.shell
 , zlib ? null
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
@@ -283,7 +284,7 @@ stdenv.mkDerivation {
 
   # callPackage not used because cc-wrapper is part of the stdenv
   # bootstrap; careful control of inputs is necessary
-  wrapper = import ./cc-wrapper.nix { inherit lib stdenv; };
+  wrapper = import ./cc-wrapper.nix { inherit lib stdenv writeScript; };
 
   installPhase =
     ''
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index c94c56daae1c..8e062b0e4ee2 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -139,7 +139,7 @@ let
         inherit (prevStage.llvmPackages) libcxx;
 
         inherit lib;
-        inherit (prevStage) coreutils gnugrep;
+        inherit (prevStage) coreutils gnugrep writeScript;
 
         stdenvNoCC = prevStage.ccWrapperStdenv;
       };
@@ -1173,7 +1173,7 @@ in
               inherit (self.llvmPackages) libcxx;
 
               inherit lib;
-              inherit (self) stdenvNoCC coreutils gnugrep;
+              inherit (self) stdenvNoCC coreutils gnugrep writeScript;
 
               shell = self.bash + "/bin/bash";
             };
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index de6608587605..7abab618f550 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -244,6 +244,7 @@ in
 
       cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
         inherit lib;
+        inherit (prevStage) writeScript;
         nativeTools  = true;
         nativePrefix = "/usr";
         nativeLibc   = true;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 35cdb6311df3..528a657cd4ba 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -192,7 +192,7 @@ let
           isGNU = true;
           libc = getLibc prevStage;
           inherit lib;
-          inherit (prevStage) coreutils gnugrep;
+          inherit (prevStage) coreutils gnugrep writeScript;
           stdenvNoCC = prevStage.ccWrapperStdenv;
           fortify-headers = prevStage.fortify-headers;
         }).overrideAttrs(a: lib.optionalAttrs (prevStage.gcc-unwrapped.passthru.isXgcc or false) {
@@ -568,6 +568,7 @@ in
         libc = getLibc self;
         inherit lib;
         inherit (self) stdenvNoCC coreutils gnugrep;
+        inherit (prevStage) writeScript;
         shell = self.bash + "/bin/bash";
         fortify-headers = self.fortify-headers;
       };
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index de447f4e7567..ba8ae643ad95 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -130,6 +130,12 @@ in
       nativeTools = true;
       nativeLibc = true;
       inherit lib nativePrefix;
+      writeScript = (import ../../build-support/trivial {
+        inherit lib stdenv stdenvNoCC;
+        lndir = null;
+        runtimeShell = null;
+        shellcheck-minimal = throw "no shellcheck in first bootstrap stage";
+      }).writeScript;
       bintools = import ../../build-support/bintools-wrapper {
         name = "bintools";
         inherit lib stdenvNoCC nativePrefix;
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
index e9e9936ccd80..107881193427 100644
--- a/pkgs/stdenv/nix/default.nix
+++ b/pkgs/stdenv/nix/default.nix
@@ -28,7 +28,7 @@ bootStages ++ [
         nativeTools = false;
         nativePrefix = lib.optionalString hostPlatform.isSunOS "/usr";
         nativeLibc = true;
-        inherit (prevStage) stdenvNoCC binutils coreutils gnugrep;
+        inherit (prevStage) stdenvNoCC binutils coreutils gnugrep writeScript;
         cc = prevStage.gcc.cc;
         isGNU = true;
         shell = prevStage.bash + "/bin/sh";
