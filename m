From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Wed, 05 Jun 2024 09:21:42 +0000
Message-ID: <317055.c2149309044@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2149309044
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hacking around a little, removing the path to `lib.getBin llvmPackages.libclang` from `libclang.dev/nix-support/propagated-build-inputs` will also allow the zig_0_12 clang build to succeed. `libclang` is just `clang-unwrapped`. perhaps clang / libclang should be modified so it doesn't propagate the unwrapped binaries?

below is just a POC that hacks up a `libclang.dev` with only `libclang.lib` in the `propogated-build-inputs`.
hack-libclang-propogated-build-inputs.diff
```diff
diff --git a/pkgs/development/compilers/zig/0.12/default.nix b/pkgs/development/compilers/zig/0.12/default.nix
index 831366419a93..86a1c73e299f 100644
--- a/pkgs/development/compilers/zig/0.12/default.nix
+++ b/pkgs/development/compilers/zig/0.12/default.nix
@@ -9,8 +9,18 @@
   stdenv,
   testers,
   zlib,
+  runCommand,
+  lndir,
 }:
 
+let
+  libclang-dev = runCommand "${llvmPackages.libclang.name}-dev" { nativeBuildInputs = [ lndir ]; } ''
+    mkdir -p $out
+    lndir ${lib.getDev llvmPackages.libclang} $out
+    rm  $out/nix-support/propagated-build-inputs
+    echo ${lib.getLib llvmPackages.libclang} > $out/nix-support/propagated-build-inputs
+  '';
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig";
   version = "0.12.0";
@@ -31,9 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     [
       libxml2
       zlib
+      libclang-dev
     ]
     ++ (with llvmPackages; [
-      libclang
       lld
       llvm
     ]);
@@ -52,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
   ];
 
+  preConfigure = ''
+    echo $CMAKE_PREFIX_PATH
+  '';
+
   env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
 
   doInstallCheck = true;
```
---

also just using full paths for `$CC` etc fixes the build too -- perhaps this is obvious.
use-full-paths.diff
```diff
diff --git a/pkgs/development/compilers/zig/0.12/default.nix b/pkgs/development/compilers/zig/0.12/default.nix
index 831366419a93..9a0f554a970f 100644
--- a/pkgs/development/compilers/zig/0.12/default.nix
+++ b/pkgs/development/compilers/zig/0.12/default.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  preConfigure = ''
+    CC=$(command -v $CC)
+    CXX=$(command -v $CXX)
+  '';
+
   cmakeFlags = [
     # file RPATH_CHANGE could not write new RPATH
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
```
---

or simply just disabling strictDeps `strictDeps = !stdenv.cc.isClang;`

disable-strictDeps-for-clang.diff
```diff
diff --git a/pkgs/development/compilers/zig/0.12/default.nix b/pkgs/development/compilers/zig/0.12/default.nix
index 831366419a93..8e09f9216728 100644
--- a/pkgs/development/compilers/zig/0.12/default.nix
+++ b/pkgs/development/compilers/zig/0.12/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  strictDeps = true;
+  strictDeps = !stdenv.cc.isClang;
 
   # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
   # work in Nix's sandbox. Use env from our coreutils instead.
```
