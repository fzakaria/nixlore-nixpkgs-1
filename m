From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_llvmPackages.stdenv:_treat_Darwin_as_a_=E2=80=9Csys?= =?utf-8?q?tem=E2=80=9D_libc++_platform?=
Date: Wed, 09 Oct 2024 02:15:16 +0000
Message-ID: <347388.patch.4814868822e9@nixpkgs.nixlore.dev>
In-Reply-To: <347388@nixpkgs.nixlore.dev>
References: <347388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347388/commits/4814868822e9db86c6259f5d75fffdcbfe46da53
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying `overrideLibcxx` by default allows various LLVM versions to use
the same underlying libc++ on Darwin. This works because libc++ is built
by default with the stable ABI. Using the same libc++ regardless of LLVM
version avoids potential ODR violations from linking multiple libc++
versions in the same process.

This is similar to the default on Linux, which uses libstdc++ instead of
libc++. On both platforms, to force a stdenv to link against that LLVM
version’s libc++, use `libcxxStdenv`.
---
 .../development/compilers/llvm/common/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index d8d1ffddc80e..0f17004ac817 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -12,6 +12,7 @@
   fetchpatch,
   fetchpatch2,
   overrideCC,
+  overrideLibcxx,
   wrapCCWith,
   wrapBintoolsWith,
   buildLlvmTools, # tools, but from the previous stage, for cross
@@ -1097,7 +1098,19 @@ let
         else
           libraries.compiler-rt-libc;
 
-      stdenv = overrideCC stdenv buildLlvmTools.clang;
+      stdenv =
+        let
+          stdenv' = overrideCC stdenv buildLlvmTools.clang;
+        in
+        # Treat libc++ as a “system” library on Darwin where all versions use the same underlying libc++.
+        # Use libcxxStdenv to use a specific version of LLVM and libc++ regardless.
+        if
+          stdenv.targetPlatform.isDarwin
+          && lib.versionOlder metadata.release_version (lib.getVersion stdenv.cc.libcxx)
+        then
+          overrideLibcxx stdenv'
+        else
+          stdenv';
 
       libcxxStdenv = overrideCC stdenv buildLlvmTools.libcxxClang;
 
