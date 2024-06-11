From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] enzyme: init at 0.0.165
Date: Tue, 11 Jun 2024 23:41:35 +0000
Message-ID: <319163.patch.ab96d4520cc7@nixpkgs.nixlore.dev>
In-Reply-To: <319163@nixpkgs.nixlore.dev>
References: <319163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319163/commits/ab96d4520cc7dd954d2f4a0157bcc69ca7acead3
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index 27d536cd2640..9c5e211d9194 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -1,12 +1,11 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   cmake,
   llvmPackages,
   git,
 }:
-stdenv.mkDerivation rec {
+llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
   version = "0.0.165";
 
@@ -24,24 +23,20 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     git
+    llvmPackages.llvm
   ];
 
-  buildInputs = with llvmPackages; [
-    llvm
-    libclang
-  ];
+  cmakeDir = "../enzyme";
 
-  cmakeFlags = [
-    "-S../enzyme"
-    "-DLLVM_DIR=${llvmPackages.llvm.dev}"
-    "-DClang_DIR=${llvmPackages.libclang.dev}"
-  ];
+  cmakeFlags = [ "-DLLVM_DIR=${llvmPackages.llvm.dev}" ];
+
+  enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://enzyme.mit.edu/";
-    description = "High-performance automatic differentiation of LLVM and MLIR.";
-    maintainers = with maintainers; [ kiranshila ];
-    platforms = platforms.all;
-    license = licenses.asl20-llvm;
+    description = "High-performance automatic differentiation of LLVM and MLIR";
+    maintainers = with lib.maintainers; [ kiranshila ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.asl20-llvm;
   };
 }
