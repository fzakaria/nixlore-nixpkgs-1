From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mlir: use MLIR_TABLEGEN_EXE in installed MlirConfig.cmake
Date: Fri, 21 Mar 2025 20:33:31 +0000
Message-ID: <391942.patch.016908f61fce@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942/commits/016908f61fceebba1b468742d3458b8c5ea6ee6d
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/mlir/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index b0c94ea462bf..c7296a7c21c7 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -45,6 +45,13 @@ stdenv.mkDerivation rec {
     ./gnu-install-dirs.patch
   ];
 
+  # Don't clobber the MLIR_TABLEGEN_EXE that we pass in, and instead let the
+  # installed MLIRConfig.cmake refer to the mlir-tblgen we pass in cmakeFlags.
+  postPatch = ''
+    substituteInPlace cmake/modules/CMakeLists.txt \
+      --replace-fail 'set(MLIR_CONFIG_TABLEGEN_EXE mlir-tblgen)' ""
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
