From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: use LLVM 19
Date: Thu, 07 Nov 2024 06:36:27 +0000
Message-ID: <354149.patch.9bb6c9266f10@nixpkgs.nixlore.dev>
In-Reply-To: <354149@nixpkgs.nixlore.dev>
References: <354149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354149/commits/9bb6c9266f10e8f0fc9d15e556fda25007772561
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_82.nix | 20 ++++++++++----------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_82.nix b/pkgs/development/compilers/rust/1_82.nix
index 9d1281352ee1..45734f893dca 100644
--- a/pkgs/development/compilers/rust/1_82.nix
+++ b/pkgs/development/compilers/rust/1_82.nix
@@ -24,8 +24,8 @@
   pkgsTargetTarget,
   makeRustPlatform,
   wrapRustcWith,
-  llvmPackages_18,
-  llvm_18,
+  llvmPackages_19,
+  llvm_19,
   wrapCCWith,
   overrideCC,
   fetchpatch,
@@ -33,7 +33,7 @@
 let
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages_18.libllvm.override (
+    pkgSet.llvmPackages_19.libllvm.override (
       {
         enableSharedLibraries = true;
       }
@@ -41,7 +41,7 @@ let
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages_18.clangUseLLVM;
+          cc = pkgSet.pkgsBuildHost.llvmPackages_19.clangUseLLVM;
         };
       }
     );
@@ -68,14 +68,14 @@ import ./default.nix
             bootBintools ? if stdenv.targetPlatform.linker == "lld" then null else pkgs.bintools,
           }:
           let
-            llvmPackages = llvmPackages_18;
+            llvmPackages = llvmPackages_19;
 
             setStdenv =
               pkg:
               pkg.override {
                 stdenv = stdenv.override {
                   allowedRequisites = null;
-                  cc = pkgsBuildHost.llvmPackages_18.clangUseLLVM;
+                  cc = pkgsBuildHost.llvmPackages_19.clangUseLLVM;
                 };
               };
           in
@@ -88,7 +88,7 @@ import ./default.nix
             libcxx = llvmPackages.libcxx.override {
               stdenv = stdenv.override {
                 allowedRequisites = null;
-                cc = pkgsBuildHost.llvmPackages_18.clangNoLibcxx;
+                cc = pkgsBuildHost.llvmPackages_19.clangNoLibcxx;
                 hostPlatform = stdenv.hostPlatform // {
                   useLLVM = !stdenv.hostPlatform.isDarwin;
                 };
@@ -102,7 +102,7 @@ import ./default.nix
           }
         ) { }
       else
-        llvmPackages_18;
+        llvmPackages_19;
 
     # Note: the version MUST be the same version that we are building. Upstream
     # ensures that each released compiler can compile itself:
@@ -139,8 +139,8 @@ import ./default.nix
 
   (
     builtins.removeAttrs args [
-      "llvmPackages_18"
-      "llvm_18"
+      "llvmPackages_19"
+      "llvm_19"
       "wrapCCWith"
       "overrideCC"
       "fetchpatch"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 997c95e0ace0..fe38fc289a07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15296,7 +15296,7 @@ with pkgs;
 
   rust_1_82 = callPackage ../development/compilers/rust/1_82.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
-    llvm_18 = llvmPackages_18.libllvm;
+    llvm_19 = llvmPackages_19.libllvm;
   };
   rust = rust_1_82;
 
