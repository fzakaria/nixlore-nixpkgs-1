From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: be extremely principled about cross builds
Date: Sun, 17 Nov 2024 17:23:00 +0000
Message-ID: <356769.patch.f5a5ea457964@nixpkgs.nixlore.dev>
In-Reply-To: <356769@nixpkgs.nixlore.dev>
References: <356769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356769/commits/f5a5ea457964ab378a006396bd889ed24baec953
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were a lot of collapsed assumptions about the cross build process
in this derivation, especially with the overloaded meanings of useLLVM.
This diff splits useLLVM into a value for each of the build, host, and
target platforms. We also specify more target-specific configure flags,
including passing through the llvm-config-native binary which is built
in some cross configurations. This also allows us to clean up some hacky
NIX_LDFLAGS code.

This commit was tested with the following build configurations:

* x86_64-freebsd -> x86_64-freebsd -> x86_64-freebsd
* x86_64-freebsd -> x86_64-freebsd -> x86_64-linux
* x86_64-freebsd -> x86_64-linux -> x86_64-linux
* x86_64-freebsd -> x86_64-freebsd -> aarch64-linux
* x86_64-freebsd -> aarch64-linux -> aarch64-linux
* x86_64-linux -> x86_64-linux -> x86_64-linux
* x86_64-linux -> x86_64-linux -> aarch64-linux
* x86_64-linux -> aarch64-linux -> aarch64-linux
* x86_64-linux -> x86_64-linux -> x86_64-freebsd
* x86_64-linux -> x86_64-freebsd -> x86_64-freebsd
---
 pkgs/development/compilers/rust/1_84.nix  |  2 +-
 pkgs/development/compilers/rust/rustc.nix | 81 +++++++++++++++++------
 2 files changed, 60 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_84.nix b/pkgs/development/compilers/rust/1_84.nix
index 5a076c84c88c..52db324dbcfa 100644
--- a/pkgs/development/compilers/rust/1_84.nix
+++ b/pkgs/development/compilers/rust/1_84.nix
@@ -36,7 +36,7 @@ let
       {
         enableSharedLibraries = true;
       }
-      // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+      // lib.optionalAttrs (pkgSet.stdenv.targetPlatform.useLLVM or false) {
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index d7a1ee625f9c..3b2daece7403 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -52,7 +52,9 @@ let
     concatStringsSep
     ;
   inherit (darwin.apple_sdk.frameworks) Security;
-  useLLVM = stdenv.targetPlatform.useLLVM or false;
+  useLLVMTarget = stdenv.targetPlatform.useLLVM or false;
+  useLLVMHost = stdenv.hostPlatform.useLLVM or false;
+  useLLVMBuild = llvmSharedForBuild.stdenv.cc.libcxx.isLLVM or false;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${targetPackages.stdenv.cc.targetPrefix}rustc";
@@ -93,19 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
     "${pkgsBuildHost.stdenv.cc.targetPrefix}pkg-config";
 
   NIX_LDFLAGS = toString (
-    # when linking stage1 libstd: cc: undefined reference to `__cxa_begin_catch'
-    # This doesn't apply to cross-building for FreeBSD because the host
-    # uses libstdc++, but the target (used for building std) uses libc++
-    optional (
-      stdenv.hostPlatform.isLinux && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD && !useLLVM
-    ) "--push-state --as-needed -lstdc++ --pop-state"
-    ++
-      optional
-        (stdenv.hostPlatform.isLinux && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD && useLLVM)
-        "--push-state --as-needed -L${llvmPackages.libcxx}/lib -lc++ -lc++abi -lLLVM-${lib.versions.major llvmPackages.llvm.version} --pop-state"
-    ++ optional (stdenv.hostPlatform.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
-    ++ optional stdenv.hostPlatform.isFreeBSD "-rpath ${llvmPackages.libunwind}/lib"
-    ++ optional stdenv.hostPlatform.isDarwin "-rpath ${llvmSharedForHost.lib}/lib"
+    optional (stdenv.buildPlatform.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
+    ++ optional stdenv.buildPlatform.isDarwin "-rpath ${llvmSharedForHost.lib}/lib"
   );
 
   # Increase codegen units to introduce parallelism within the compiler.
@@ -199,15 +190,23 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals (!withBundledLLVM) [
       "--enable-llvm-link-shared"
       "${setBuild}.llvm-config=${llvmSharedForBuild.dev}/bin/llvm-config"
-      "${setHost}.llvm-config=${llvmSharedForHost.dev}/bin/llvm-config"
-      "${setTarget}.llvm-config=${llvmSharedForTarget.dev}/bin/llvm-config"
     ]
+    ++ (
+      if (llvmShared.stdenv.hostPlatform == llvmShared.stdenv.buildPlatform) then
+        [
+          "${setHost}.llvm-config=${llvmShared.dev}/bin/llvm-config"
+        ]
+      else
+        [
+          "${setHost}.llvm-config=${llvmShared.dev}/bin/llvm-config-native"
+        ]
+    )
     ++ optionals fastCross [
       # Since fastCross only builds std, it doesn't make sense (and
       # doesn't work) to build a linker.
       "--disable-llvm-bitcode-linker"
     ]
-    ++ optionals (stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.useLLVM or false)) [
+    ++ optionals (stdenv.targetPlatform.isLinux && !useLLVMTarget) [
       "--enable-profiler" # build libprofiler_builtins
     ]
     ++ optionals stdenv.buildPlatform.isMusl [
@@ -226,9 +225,34 @@ stdenv.mkDerivation (finalAttrs: {
       # https://github.com/rust-lang/rust/issues/92173
       "--set rust.jemalloc"
     ]
-    ++ optionals (useLLVM && !stdenv.targetPlatform.isFreeBSD) [
+    ++ [
       # https://github.com/NixOS/nixpkgs/issues/311930
-      "--llvm-libunwind=${if withBundledLLVM then "in-tree" else "system"}"
+      "${setBuild}.llvm-libunwind=${
+        if (!useLLVMBuild || stdenv.buildPlatform.isFreeBSD) then
+          "no"
+        else if withBundledLLVM then
+          "in-tree"
+        else
+          "system"
+      }"
+      "${setHost}.llvm-libunwind=${
+        if (!useLLVMHost || stdenv.hostPlatform.isFreeBSD) then
+          "no"
+        else if withBundledLLVM then
+          "in-tree"
+        else
+          "system"
+      }"
+      "${setTarget}.llvm-libunwind=${
+        if (!useLLVMTarget || stdenv.targetPlatform.isFreeBSD) then
+          "no"
+        else if withBundledLLVM then
+          "in-tree"
+        else
+          "system"
+      }"
+    ]
+    ++ optionals (withBundledLLVM && useLLVMHost) [
       "--enable-use-libcxx"
     ];
 
@@ -311,7 +335,7 @@ stdenv.mkDerivation (finalAttrs: {
       directory = "vendor"
       EOF
     ''
-    + lib.optionalString (stdenv.hostPlatform.isFreeBSD) ''
+    + lib.optionalString (stdenv.buildPlatform.isFreeBSD) ''
       # lzma-sys bundles an old version of xz that doesn't build
       # on modern FreeBSD, use the system one instead
       substituteInPlace src/bootstrap/src/core/build_steps/tool.rs \
@@ -340,6 +364,13 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config
       xz
     ]
+    # splicing isn't working here - saying llvmPackages.libcxx here does not give you libcxx for the build platform.
+    # e.g. if you're doing linux -> freebsd -> freebsd cross, the libcxx here would be linked against freebsd libc.so.7
+    ++ optionals (!withBundledLLVM && useLLVMBuild) [
+      llvmSharedForBuild.stdenv.cc.libcxx
+      pkgsBuildBuild.llvmPackages.libunwind
+    ]
+    ++ optional (!withBundledLLVM) llvmSharedForBuild.lib
     ++ optionals fastCross [
       lndir
       makeWrapper
@@ -353,7 +384,8 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
     ]
     ++ optional (!withBundledLLVM) llvmShared.lib
-    ++ optional (useLLVM && !withBundledLLVM && !stdenv.targetPlatform.isFreeBSD) [
+    ++ optional (!withBundledLLVM && (useLLVMHost || useLLVMTarget)) llvmPackages.libcxx
+    ++ optionals (useLLVMHost && !withBundledLLVM && !stdenv.hostPlatform.isFreeBSD) [
       llvmPackages.libunwind
       # Hack which is used upstream https://github.com/gentoo/gentoo/blob/master/dev-lang/rust/rust-1.78.0.ebuild#L284
       (runCommandLocal "libunwind-libgcc" { } ''
@@ -402,7 +434,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     llvm = llvmShared;
-    inherit llvmPackages;
+    inherit
+      llvmPackages
+      llvmSharedForBuild
+      llvmSharedForHost
+      llvmSharedForTarget
+      ;
     inherit (rustc) tier1TargetPlatforms targetPlatforms badTargetPlatforms;
     tests = {
       inherit fd ripgrep wezterm;
