From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] pkgs/stdenv/darwin: switch to using the system libc++ by default
Date: Tue, 15 Apr 2025 00:41:34 +0000
Message-ID: <398727.patch.c4c5d25f13ba@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727/commits/c4c5d25f13ba0b54aedf0f4094a8b835766f5389
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         |  5 ++++-
 pkgs/stdenv/darwin/default.nix                | 19 +++++++++++++------
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index e3f8c25ad46c..e86e5701a35c 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -200,6 +200,8 @@ let
       clang =
         if stdenv.targetPlatform.libc == null then
           tools.clangNoLibc
+        else if stdenv.targetPlatform.isDarwin then
+          tools.systemLibcxxClang
         else if stdenv.targetPlatform.useLLVM or false then
           tools.clangUseLLVM
         else if (pkgs.targetPackages.stdenv or args.stdenv).cc.isGNU then
@@ -299,7 +301,8 @@ let
 
       clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
         cc = tools.clang-unwrapped;
-        libcxx = targetLlvmLibraries.libcxx;
+        # This is used to build compiler-rt. Make sure to use the system libc++ on Darwin.
+        libcxx = if stdenv.hostPlatform.isDarwin then darwin.libcxx else targetLlvmLibraries.libcxx;
         bintools = bintools';
         extraPackages = [
           targetLlvmLibraries.compiler-rt-no-libc
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d7f4145ed3b9..0edf63dbc71e 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -133,7 +133,14 @@ let
 
             isClang = true;
             inherit (prevStage) libc;
-            inherit (prevStage.llvmPackages) libcxx;
+            # TODO: replace with `darwin.libcxx` once the bootstrap tools no longer have libc++.
+            libcxx =
+              if
+                prevStage.darwin.libcxx == null || name == "bootstrap-stage1" || name == "bootstrap-stage-xclang"
+              then
+                prevStage.llvmPackages.libcxx
+              else
+                prevStage.darwin.libcxx;
 
             inherit lib;
             inherit (prevStage) coreutils gnugrep;
@@ -298,6 +305,7 @@ let
 
   # LLVM tools packages are staged separately (xclang, stage3) from LLVM libs (xclang).
   llvmLibrariesPackages = prevStage: { inherit (prevStage.llvmPackages) compiler-rt libcxx; };
+  llvmLibrariesDarwinDepsNoCC = prevStage: { inherit (prevStage.darwin) libcxx; };
   llvmLibrariesDeps = _: { };
 
   llvmToolsPackages = prevStage: {
@@ -365,6 +373,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
       darwin = {
         binutils = null;
         binutils-unwrapped = null;
+        libcxx = null;
         libSystem = null;
         sigtool = null;
       };
@@ -986,7 +995,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                   _: _:
                   llvmToolsPackages prevStage
                   // {
-                    libcxxClang = super.wrapCCWith rec {
+                    systemLibcxxClang = super.wrapCCWith rec {
                       nativeTools = false;
                       nativeLibc = false;
 
@@ -1008,7 +1017,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
                       isClang = true;
                       libc = self.darwin.libSystem;
-                      inherit (self.llvmPackages) libcxx;
+                      inherit (self.darwin) libcxx;
 
                       inherit lib;
                       inherit (self)
@@ -1160,6 +1169,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           ]
           ++ lib.optionals localSystem.isx86_64 [ prevStage.darwin.Csu ]
           ++ (with prevStage.darwin; [
+            libcxx
             libiconv.out
             libresolv.out
             libsbuf.out
@@ -1172,8 +1182,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             (lib.getLib clang-unwrapped)
             compiler-rt
             compiler-rt.dev
-            libcxx
-            libcxx.dev
             lld
             llvm
             llvm.lib
@@ -1268,7 +1276,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
     assert isBuiltByNixpkgsCompiler prevStage.llvmPackages.clang-unwrapped;
     assert isBuiltByNixpkgsCompiler prevStage.llvmPackages.libllvm;
-    assert isBuiltByNixpkgsCompiler prevStage.llvmPackages.libcxx;
     assert isBuiltByNixpkgsCompiler prevStage.llvmPackages.compiler-rt;
 
     # Make sure these evaluate since they were disabled explicitly in the bootstrap.
