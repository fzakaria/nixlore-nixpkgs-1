From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rust: track latest LLVM to simplify version bumps
Date: Fri, 16 May 2025 21:44:08 +0000
Message-ID: <407738.patch.deb4234fc197@nixpkgs.nixlore.dev>
In-Reply-To: <407738@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738/commits/deb4234fc197cd142ce26b0138a3026abbc0be03
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_89.nix | 17 ++++++++---------
 pkgs/top-level/all-packages.nix          |  4 +---
 2 files changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_89.nix b/pkgs/development/compilers/rust/1_89.nix
index 5690db67d8c3..a86ba5b62a23 100644
--- a/pkgs/development/compilers/rust/1_89.nix
+++ b/pkgs/development/compilers/rust/1_89.nix
@@ -20,8 +20,8 @@
   pkgsTargetTarget,
   makeRustPlatform,
   wrapRustcWith,
-  llvmPackages_20,
-  llvm_20,
+  llvmPackages,
+  llvm,
   wrapCCWith,
   overrideCC,
   fetchpatch,
@@ -29,7 +29,7 @@
 let
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages_20.libllvm.override (
+    pkgSet.llvmPackages.libllvm.override (
       {
         enableSharedLibraries = true;
       }
@@ -37,7 +37,7 @@ let
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages_20.clangUseLLVM;
+          cc = pkgSet.pkgsBuildHost.llvmPackages.clangUseLLVM;
         };
       }
     );
@@ -51,12 +51,11 @@ import ./default.nix
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
     llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
 
+    inherit llvmPackages;
+
     # For use at runtime
     llvmShared = llvmSharedFor pkgsHostTarget;
 
-    # Expose llvmPackages used for rustc from rustc via passthru for LTO in Firefox
-    llvmPackages = llvmPackages_20;
-
     # Note: the version MUST be the same version that we are building. Upstream
     # ensures that each released compiler can compile itself:
     # https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
@@ -87,8 +86,8 @@ import ./default.nix
 
   (
     builtins.removeAttrs args [
-      "llvmPackages_20"
-      "llvm_20"
+      "llvmPackages"
+      "llvm"
       "wrapCCWith"
       "overrideCC"
       "pkgsHostTarget"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfbf32fb5340..097b22ce5688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5526,9 +5526,7 @@ with pkgs;
   wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
-  rust_1_89 = callPackage ../development/compilers/rust/1_89.nix {
-    llvm_20 = llvmPackages_20.libllvm;
-  };
+  rust_1_89 = callPackage ../development/compilers/rust/1_89.nix { };
   rust = rust_1_89;
 
   mrustc = callPackage ../development/compilers/mrustc { };
