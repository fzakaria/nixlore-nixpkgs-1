From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 06:49:14 +0000
Message-ID: <302489.c2051099815@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051099815
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit will probably not be reverted, since LLVM 17+ doesn't (officially) support macOS 10.12. Probably just do
```diff
diff --git a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
index f51316beb570..a7e0dd05a95c 100644
--- a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
@@ -106,7 +106,8 @@ stdenv.mkDerivation {
       --replace 'set(X86 i386)' 'set(X86 i386 i486 i586 i686)'
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace cmake/config-ix.cmake \
-      --replace 'set(COMPILER_RT_HAS_TSAN TRUE)' 'set(COMPILER_RT_HAS_TSAN FALSE)'
+      --replace 'set(COMPILER_RT_HAS_TSAN TRUE)' 'set(COMPILER_RT_HAS_TSAN FALSE)' \
+      --replace 'set(DEFAULT_SANITIZER_MIN_OSX_VERSION 10.13)' 'set(DEFAULT_SANITIZER_MIN_OSX_VERSION 10.10)'
   '' + lib.optionalString (useLLVM && !haveLibc) ''
     substituteInPlace lib/builtins/aarch64/sme-libc-routines.c \
       --replace "<stdlib.h>" "<stddef.h>"
```
