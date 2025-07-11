From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gccNGPackages_15.gfortran: fix missing spec file
Date: Fri, 11 Jul 2025 20:05:17 +0000
Message-ID: <424411.patch.dffc94678602@nixpkgs.nixlore.dev>
In-Reply-To: <424411@nixpkgs.nixlore.dev>
References: <424411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424411/commits/dffc94678602a9b9be0e960ba4dfdd6d5e2cff4c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/ng/common/default.nix         | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 1b83e75015f9..98ce3bb89c1e 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -121,6 +121,21 @@ makeScopeWithSplicing' {
       };
 
       gfortran = wrapCCWith rec {
+        cc = gccPackages.gfortran-unwrapped;
+        libcxx = targetGccPackages.libstdcxx;
+        bintools = binutils;
+        extraPackages = [
+          targetGccPackages.libgcc
+        ];
+        nixSupport.cc-cflags = [
+          "-B${targetGccPackages.libgcc}/lib"
+          "-B${targetGccPackages.libssp}/lib"
+          "-B${targetGccPackages.libatomic}/lib"
+          "-B${targetGccPackages.libgfortran}/lib/"
+        ];
+      };
+
+      gfortranNoLibgfortran = wrapCCWith rec {
         cc = gccPackages.gfortran-unwrapped;
         libcxx = targetGccPackages.libstdcxx;
         bintools = binutils;
@@ -211,7 +226,7 @@ makeScopeWithSplicing' {
 
       libgfortran = callPackage ./libgfortran {
         stdenv = overrideCC stdenv buildGccPackages.gcc;
-        inherit (buildGccPackages) gfortran;
+        gfortran = buildGccPackages.gfortranNoLibgfortran;
       };
 
       libstdcxx = callPackage ./libstdcxx {
