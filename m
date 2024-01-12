From: "Sameer Rahmani" <lxsameer@lxsameer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/compilers/llvm/17/mlir/default.nix
Date: Fri, 12 Jan 2024 20:20:22 +0000
Message-ID: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
In-Reply-To: <280572@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572/commits/da2ccc5719c79b28f4bacd20c20ce897e87f605b
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/development/compilers/llvm/17/mlir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
index ef4666b1dc99..8e99fa0fe337 100644
--- a/pkgs/development/compilers/llvm/17/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/17/mlir/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     "-DLLVM_LINK_LLVM_DYLIB=off"
   ] ++ lib.optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
     "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
-    #"-DMLIR_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/mlir-tblgen"
+    "-DMLIR_TABLEGEN_EXE=${buildLlvmTools.mlir}/bin/mlir-tblgen"
   ];
 
   outputs = [ "out" "dev" ];
