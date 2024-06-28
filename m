From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rustc: do not use clang-built llvm on wasi, as it doesn't build and is unnecessary
Date: Fri, 28 Jun 2024 13:54:15 +0000
Message-ID: <323161.patch.4d76556fcafe@nixpkgs.nixlore.dev>
In-Reply-To: <323161@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161/commits/4d76556fcafec46b134296418cca595abf8c40ef
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_81.nix | 29 +++++++++++++-----------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_81.nix b/pkgs/development/compilers/rust/1_81.nix
index b433504c8154..c482e23099c5 100644
--- a/pkgs/development/compilers/rust/1_81.nix
+++ b/pkgs/development/compilers/rust/1_81.nix
@@ -32,18 +32,21 @@
 let
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages_18.libllvm.override (
-      {
-        enableSharedLibraries = true;
-      }
-      // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-        # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
-        stdenv = pkgSet.stdenv.override {
-          allowedRequisites = null;
-          cc = pkgSet.llvmPackages_18.clangUseLLVM;
-        };
-      }
-    );
+    if !stdenv.targetPlatform.isWasi then
+      pkgSet.llvmPackages_18.libllvm.override (
+        {
+          enableSharedLibraries = true;
+        }
+        // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+          # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
+          stdenv = pkgSet.stdenv.override {
+            allowedRequisites = null;
+            cc = pkgSet.llvmPackages_18.clangUseLLVM;
+          };
+        }
+      )
+    else
+      pkgSet.llvmPackages_18.libllvm;
 in
 import ./default.nix
   {
@@ -59,7 +62,7 @@ import ./default.nix
 
     # Expose llvmPackages used for rustc from rustc via passthru for LTO in Firefox
     llvmPackages =
-      if (stdenv.targetPlatform.useLLVM or false) then
+      if ((stdenv.targetPlatform.useLLVM or false) && !stdenv.targetPlatform.isWasi) then
         callPackage (
           {
             pkgs,
