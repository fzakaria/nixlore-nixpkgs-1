From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pkgs/top-level: make package sets composable
Date: Sat, 08 Feb 2025 12:24:46 +0000
Message-ID: <380342.patch.acbabb9bdece@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342/commits/acbabb9bdece306cda9ba1a084f33112c39f5765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The various pkgsXYZ top-level package sets did not pass localSystem /
crossSystem to lower levels, so far. This change propagates original
arguments to lower levels, which include the overrides made by an upper
package sets.

There is an extensive test-suite to test various combinations of package
sets in pkgs/test/top-level. There are a few basic promises made:

- Package sets must be idempotent. pkgsMusl.pkgsMusl === pkgsMusl.

- Once pkgsCross is used any subsequent package sets should affect the
  **host platform** and not the build platform. Examples:
  - pkgsMusl.pkgsCross.aarch64-multiplatform is a cross compilation from
musl to glibc/aarch64
  - pkgsCross.aarch64-multiplatform.pkgsMusl is a cross compilation to
musl/aarch64

- Modifications from an earlier layer should not be lost, unless
  explicitly overwritten. Examples:
  - pkgsStatic.pkgsMusl should still be static.
  - pkgsStatic.pkgsCross.gnu64 should be static, but with glibc instead
of musl.

Exceptions / TODOs:
- pkgsExtraHardening is currently not idempotent, because it applies the
  same flags over and over again.

Resolves #136549
Resolves #114510
Resolves #212494
Resolves #281596
---
 lib/systems/default.nix       |  3 ++
 lib/tests/systems.nix         |  1 +
 pkgs/test/top-level/stage.nix | 39 +++++++++++++-------------
 pkgs/top-level/stage.nix      | 52 +++++++++++++++++++----------------
 4 files changed, 53 insertions(+), 42 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 67bd9826465c..f3df685f9c30 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -534,6 +534,9 @@ let
               "-uefi"
             ];
           };
+        }
+        // {
+          override = allArgs.override or (newArgs: elaborate (allArgs // newArgs));
         };
     in
     assert final.useAndroidPrebuilt -> final.isAndroid;
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 941f887304d3..d5189e1b6506 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -281,6 +281,7 @@ lib.runTests (
                 emulatorAvailable = null;
                 staticEmulatorAvailable = null;
                 isCompatible = null;
+                override = null;
               } ? ${platformAttrName};
           };
 
diff --git a/pkgs/test/top-level/stage.nix b/pkgs/test/top-level/stage.nix
index 84985c62d425..9b21871db484 100644
--- a/pkgs/test/top-level/stage.nix
+++ b/pkgs/test/top-level/stage.nix
@@ -87,36 +87,37 @@ assert isIdempotent "pkgsStatic";
 assert isIdempotent "pkgsi686Linux";
 assert isIdempotent "pkgsx86_64Darwin";
 
-# TODO: fails
-# assert isNoop [ "pkgsStatic" ] "pkgsMusl";
-# TODO: fails because of ppc64-musl
-# assert lib.all (sys: isNoop [ "pkgsCross" sys ] "pkgsMusl") allMuslExamples;
+assert isNoop [ "pkgsStatic" ] "pkgsMusl";
+assert lib.all (sys: isNoop [ "pkgsCross" sys ] "pkgsMusl") allMuslExamples;
 # This will fail on all systems which are not handled in pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix,
 # for example armv6l-linux, powerpc64le-linux, riscv64-linux
 assert lib.all (sys: isNoop [ "pkgsCross" sys ] "pkgsLLVM") allLLVMExamples;
 
-# TODO: fails
-# assert isComposable "pkgsExtraHardening";
-# assert isComposable "pkgsLLVM";
+assert isComposable "pkgsExtraHardening";
+assert isComposable "pkgsLLVM";
+# TODO: Results in infinite recursion
 # assert isComposable "pkgsLLVMLibc";
-# assert isComposable "pkgsArocc";
-# assert isComposable "pkgsZig";
-# TODO: attribute 'abi' missing
-# assert isComposable "pkgsMusl";
-# TODO: fails
-# assert isComposable "pkgsStatic";
-# assert isComposable "pkgsi686Linux";
+assert isComposable "pkgsArocc";
+assert isComposable "pkgsZig";
+assert isComposable "pkgsMusl";
+assert isComposable "pkgsStatic";
+assert isComposable "pkgsi686Linux";
 
 # Special cases regarding buildPlatform vs hostPlatform
 # TODO: fails
 # assert discardEvaluationErrors (pkgsCross.gnu64.pkgsMusl.stdenv.hostPlatform.isMusl);
 # assert discardEvaluationErrors (pkgsCross.gnu64.pkgsi686Linux.stdenv.hostPlatform.isx86_32);
-# assert discardEvaluationErrors (pkgsCross.mingwW64.pkgsLinux.stdenv.hostPlatform.isLinux);
-# assert discardEvaluationErrors (pkgsCross.aarch64-darwin.pkgsx86_64Darwin.stdenv.hostPlatform.isx86_64);
+assert discardEvaluationErrors (pkgsCross.mingwW64.pkgsLinux.stdenv.hostPlatform.isLinux);
+assert discardEvaluationErrors (
+  pkgsCross.aarch64-darwin.pkgsx86_64Darwin.stdenv.hostPlatform.isx86_64
+);
 
 # pkgsCross should keep upper cross settings
-# TODO: fails
-# assert discardEvaluationErrors (with pkgsStatic.pkgsCross.gnu64.stdenv.hostPlatform; isGnu && isStatic);
-# assert discardEvaluationErrors (with pkgsLLVM.pkgsCross.musl64.stdenv.hostPlatform; isMusl && useLLVM);
+assert discardEvaluationErrors (
+  with pkgsStatic.pkgsCross.gnu64.stdenv.hostPlatform; isGnu && isStatic
+);
+assert discardEvaluationErrors (
+  with pkgsLLVM.pkgsCross.musl64.stdenv.hostPlatform; isMusl && useLLVM
+);
 
 emptyFile
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 750d8a9631fd..bd4a2ac8f5ab 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -215,6 +215,7 @@ let
   # these will instantiate a new version of allPackages.
   otherPackageSets =
     let
+      isNative = lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform;
       mkPkgs =
         name: nixpkgsArgs:
         nixpkgsFun (
@@ -237,13 +238,15 @@ let
       # that target system. For instance, pkgsCross.raspberryPi.hello,
       # will refer to the "hello" package built for the ARM6-based
       # Raspberry Pi.
-      pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
+      pkgsCross = lib.mapAttrs (
+        n: crossSystem: nixpkgsFun { crossSystem = stdenv.hostPlatform.override crossSystem; }
+      ) lib.systems.examples;
 
       pkgsLLVM = mkPkgs "pkgsLLVM" {
         # Bootstrap a cross stdenv using the LLVM toolchain.
         # This is currently not possible when compiling natively,
         # so we don't need to check hostPlatform != buildPlatform.
-        crossSystem = stdenv.hostPlatform // {
+        crossSystem = stdenv.hostPlatform.override {
           useLLVM = true;
           linker = "lld";
         };
@@ -253,7 +256,7 @@ let
         # Bootstrap a cross stdenv using LLVM libc.
         # This is currently not possible when compiling natively,
         # so we don't need to check hostPlatform != buildPlatform.
-        crossSystem = stdenv.hostPlatform // {
+        crossSystem = stdenv.hostPlatform.override {
           config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
           libc = "llvm";
         };
@@ -263,7 +266,7 @@ let
         # Bootstrap a cross stdenv using the Aro C compiler.
         # This is currently not possible when compiling natively,
         # so we don't need to check hostPlatform != buildPlatform.
-        crossSystem = stdenv.hostPlatform // {
+        crossSystem = stdenv.hostPlatform.override {
           useArocc = true;
           linker = "lld";
         };
@@ -273,7 +276,7 @@ let
         # Bootstrap a cross stdenv using the Zig toolchain.
         # This is currently not possible when compiling natively,
         # so we don't need to check hostPlatform != buildPlatform.
-        crossSystem = stdenv.hostPlatform // {
+        crossSystem = stdenv.hostPlatform.override {
           useZig = true;
           linker = "lld";
         };
@@ -285,7 +288,7 @@ let
       pkgsMusl =
         if stdenv.hostPlatform.isLinux && stdenv.buildPlatform.is64bit then
           mkPkgs "pkgsMusl" {
-            ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
+            ${if isNative then "localSystem" else "crossSystem"} = stdenv.hostPlatform.override {
               config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);
             };
           }
@@ -297,7 +300,7 @@ let
       pkgsi686Linux =
         if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then
           mkPkgs "pkgsi686Linux" {
-            ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
+            ${if isNative then "localSystem" else "crossSystem"} = stdenv.hostPlatform.override {
               config = lib.systems.parse.tripleFromSystem (
                 stdenv.hostPlatform.parsed
                 // {
@@ -313,9 +316,9 @@ let
       pkgsx86_64Darwin =
         if stdenv.hostPlatform.isDarwin then
           mkPkgs "pkgsx86_64Darwin" {
-            localSystem = {
+            ${if isNative then "localSystem" else "crossSystem"} = stdenv.hostPlatform.override {
               config = lib.systems.parse.tripleFromSystem (
-                stdenv.hostPlatform.parsed
+                stdenv.buildPlatform.parsed
                 // {
                   cpu = lib.systems.parse.cpuTypes.x86_64;
                 }
@@ -326,30 +329,33 @@ let
           throw "x86_64 Darwin package set can only be used on Darwin systems.";
 
       # If already linux: the same package set unaltered
-      # Otherwise, return a natively built linux package set for the current cpu architecture string.
+      # Otherwise, return a linux package set for the current cpu architecture string.
+      # ABI and other details will be set to the default for the cpu/os pair.
       pkgsLinux =
         if stdenv.hostPlatform.isLinux then
           self
         else
           mkPkgs "pkgsLinux" {
-            localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
+            ${if isNative then "localSystem" else "crossSystem"} =
+              lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
           };
 
       # Fully static packages.
       # Currently uses Musl on Linux (couldn’t get static glibc to work).
       pkgsStatic = mkPkgs "pkgsStatic" {
-        crossSystem = {
-          isStatic = true;
-          config = lib.systems.parse.tripleFromSystem (
-            if stdenv.hostPlatform.isLinux then
-              makeMuslParsedPlatform stdenv.hostPlatform.parsed
-            else
-              stdenv.hostPlatform.parsed
-          );
-          gcc =
-            lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; }
-            // stdenv.hostPlatform.gcc or { };
-        };
+        crossSystem = stdenv.hostPlatform.override (
+          {
+            isStatic = true;
+          }
+          // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+            config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);
+          }
+          // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
+            gcc = {
+              abi = "elfv2";
+            } // stdenv.hostPlatform.gcc or { };
+          }
+        );
       };
 
       pkgsExtraHardening = mkPkgs "pkgsExtraHardening" {
