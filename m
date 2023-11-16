From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] llvm: fixes
Date: Thu, 16 Nov 2023 07:01:04 +0000
Message-ID: <267814.patch.754c28479e05@nixpkgs.nixlore.dev>
In-Reply-To: <267814@nixpkgs.nixlore.dev>
References: <267814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267814/commits/754c28479e0525ef52a36059b6b12f9e17c9acd5
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/compiler-rt/default.nix          |  3 +--
 pkgs/development/compilers/llvm/16/default.nix         | 10 ----------
 .../compilers/llvm/17/compiler-rt/default.nix          |  2 +-
 pkgs/development/compilers/llvm/17/default.nix         |  2 --
 4 files changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
index 3df89bc142d2..54c19579364c 100644
--- a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv, llvm_meta, version
 , monorepoSrc, runCommand
-, cmake, ninja, python3, xcbuild, libllvm, linuxHeaders, libxcrypt
-, cmake, ninja, python3, xcbuild, libllvm, libcxx, linuxHeaders, libcxxabi, libxcrypt
+, cmake, ninja, python3, xcbuild, libllvm, libcxx, linuxHeaders, libxcrypt
 , doFakeLibgcc ? stdenv.hostPlatform.isFreeBSD
 }:
 
diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index c2f057eabbff..910e4cb9418b 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -218,7 +218,6 @@ cc = tools.clang-unwrapped;
 libcxx = targetLlvmLibraries.libcxx;
 bintools = bintools';
 extraPackages = [
-libcxx.cxxabi
 targetLlvmLibraries.compiler-rt-libc
 ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
 targetLlvmLibraries.libunwind
@@ -243,7 +242,6 @@ cc = tools.clang-unwrapped;
 libcxx = targetLlvmLibraries.libcxx;
 bintools = bintools';
 extraPackages = [
-  libcxx.cxxabi
   targetLlvmLibraries.compiler-rt-no-libc
 ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
   targetLlvmLibraries.libunwind
@@ -308,14 +306,6 @@ nixSupport.cc-cflags = [
     };
   });
 
-# Has to be in tools despite mostly being a library,
-# because we use a native helper executable from a
-# non-cross build in cross builds.
-libclc = callPackage ../common/libclc.nix {
-inherit buildLlvmTools;
-};
-});
-
 libraries = lib.makeExtensible (libraries: let
 callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake ninja libxml2 python3 release_version version monorepoSrc; });
 in {
diff --git a/pkgs/development/compilers/llvm/17/compiler-rt/default.nix b/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
index 8d032db324f0..87c94a396a91 100644
--- a/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, llvm_meta, version
 , monorepoSrc, runCommand
-, cmake, ninja, python3, xcbuild, libllvm, linuxHeaders, libcxx, libcxxabi, libxcrypt
+, cmake, ninja, python3, xcbuild, libllvm, linuxHeaders, libcxx, libxcrypt
 , doFakeLibgcc ? stdenv.hostPlatform.isFreeBSD
 }:
 
diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
index 8ef17b3d8e08..7651672b7cd9 100644
--- a/pkgs/development/compilers/llvm/17/default.nix
+++ b/pkgs/development/compilers/llvm/17/default.nix
@@ -203,7 +203,6 @@ in let
       libcxx = targetLlvmLibraries.libcxx;
       bintools = bintools';
       extraPackages = [
-        libcxx.cxxabi
         targetLlvmLibraries.compiler-rt-libc
       ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
         targetLlvmLibraries.libunwind
@@ -226,7 +225,6 @@ in let
       libcxx = targetLlvmLibraries.libcxx;
       bintools = bintools';
       extraPackages = [
-        libcxx.cxxabi
         targetLlvmLibraries.compiler-rt-no-libc
       ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
         targetLlvmLibraries.libunwind
