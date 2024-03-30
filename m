From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: add libedit
Date: Sat, 30 Mar 2024 03:32:18 +0000
Message-ID: <300157.patch.b486a439b1bc@nixpkgs.nixlore.dev>
In-Reply-To: <300157@nixpkgs.nixlore.dev>
References: <300157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300157/commits/b486a439b1bc88aa4971b8f0b61d56a091e296c3
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes about 250KiB of closure size, which is not really
appreciably making anything worse given how big LLVM is.

It fixes https://github.com/NixOS/nixpkgs/issues/85217 in which
clang-query and probably some other tools had broken line editing.

Expected result on macOS:

```
$ ./result/bin/clang-repl
clang-repl> in<TAB>
int
clang-repl> int
__clang_Interpreter_NewTag
const
operator
volatile
clang-repl> int f = 2;
clang-repl>
```

This winds up in the stdenv on macOS due to libllvm which may be
undesirable? It's pretty small, so I'm not sure! It doesn't wind up in
the runtime closure of pkgs.hello on macOS. I'm not 100% confident in my
changes to the macOS stages.
On inspection on macOS, libedit is a build-time but not runtime input to
pkgs.stdenvNoCC (hm...), and expectedly a runtime input to pkgs.stdenv.

I've built up to pkgsLLVM.hello on x86_64-linux and pkgs.hello on
aarch64-darwin.

Assisted-By: Claude Code (Opus 5.5)
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 5 +++++
 pkgs/stdenv/darwin/default.nix                          | 9 +++++++--
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix           | 2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 9328b051301e..07d62095d471 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -16,6 +16,7 @@
   libbfd,
   libpfm,
   libxml2,
+  libedit,
   ncurses,
   version,
   release_version,
@@ -33,6 +34,8 @@
     && !stdenv.hostPlatform.isAarch,
   enablePolly ? true,
   enableTerminfo ? true,
+  # Line editing for interactive tools like clang-query
+  enableLibedit ? lib.meta.availableOn stdenv.hostPlatform libedit,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
   fetchpatch,
@@ -316,6 +319,7 @@ stdenv.mkDerivation (
       libffi
       python3 # for opt-viewer scripts
     ]
+    ++ optional enableLibedit libedit
     ++ optional enablePFM libpfm; # exegesis
 
     propagatedBuildInputs = [
@@ -537,6 +541,7 @@ stdenv.mkDerivation (
         (lib.cmakeFeature "LLVM_DEFAULT_TARGET_TRIPLE" stdenv.hostPlatform.config)
         (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
         (lib.cmakeBool "LLVM_ENABLE_TERMINFO" enableTerminfo)
+        (lib.cmakeFeature "LLVM_ENABLE_LIBEDIT" (if enableLibedit then "FORCE_ON" else "OFF"))
         (lib.cmakeBool "LLVM_INCLUDE_TESTS" finalAttrs.finalPackage.doCheck)
       ]
       ++ optionals stdenv.hostPlatform.isStatic [
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 80a4e9217a73..1ed56cf2a9d7 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -199,7 +199,6 @@ let
       groff
       jq
       kyua
-      libedit
       libtool
       m4
       meson
@@ -264,7 +263,12 @@ let
       ;
   };
 
-  llvmToolsDeps = prevStage: { inherit (prevStage) libffi; };
+  llvmToolsDeps = prevStage: {
+    inherit (prevStage)
+      libedit
+      libffi
+      ;
+  };
 
   # SDK packages include propagated packages and source release packages built during the bootstrap.
   sdkPackages = prevStage: {
@@ -1028,6 +1032,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               gzip
               ld64.lib
               ld64.out
+              libedit.out
               libffi.out
               libxml2.out
               ncurses.dev
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 5d49a50c4985..4a0fd828b746 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -20,6 +20,7 @@
   gzip,
   jq,
   ld64,
+  libedit,
   libffi,
   libiconv,
   libplist,
@@ -168,6 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -d ${getLib llvmPackages.compiler-rt}/lib/darwin/libclang_rt.{,profile_}osx.a  $out/lib/darwin
       cp -d ${getLib llvmPackages.compiler-rt}/lib/libclang_rt.{,profile_}osx.a $out/lib
       cp -d ${getLib llvmPackages.llvm}/lib/libLLVM.dylib $out/lib
+      cp -d ${getLib libedit}/lib/libedit*.dylib $out/lib
       cp -d ${getLib libffi}/lib/libffi*.dylib $out/lib
 
       cp -rd ${getDev llvmPackages.libcxx}/include/c++ $out/include
