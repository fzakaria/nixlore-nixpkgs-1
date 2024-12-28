From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] triton-llvm: minor refactoring
Date: Sat, 28 Dec 2024 11:00:49 +0000
Message-ID: <368790.patch.dcb0e3b3307c@nixpkgs.nixlore.dev>
In-Reply-To: <368790@nixpkgs.nixlore.dev>
References: <368790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368790/commits/dcb0e3b3307c576df828088cf5c23b83228aca16
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triton-llvm/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 3d0e1661763e..982bb12f4bc4 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -189,20 +189,21 @@ stdenv.mkDerivation (finalAttrs: {
     );
 
   postPatch =
+    # `CMake Error: cannot write to file "/build/source/llvm/build/lib/cmake/mlir/MLIRTargets.cmake": Permission denied`
     ''
-      # `CMake Error: cannot write to file "/build/source/llvm/build/lib/cmake/mlir/MLIRTargets.cmake": Permission denied`
       chmod +w -R ./mlir
       patchShebangs ./mlir/test/mlir-reduce
-
-      # FileSystem permissions tests fail with various special bits
+    ''
+    # FileSystem permissions tests fail with various special bits
+    + ''
       rm llvm/test/tools/llvm-objcopy/ELF/mirror-permissions-unix.test
       rm llvm/unittests/Support/Path.cpp
 
       substituteInPlace llvm/unittests/Support/CMakeLists.txt \
-        --replace "Path.cpp" ""
+        --replace-fail "Path.cpp" ""
     ''
+    # Not sure why this fails
     + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-      # Not sure why this fails
       rm llvm/test/tools/llvm-exegesis/AArch64/latency-by-opcode-name.s
     '';
 
@@ -221,14 +222,15 @@ stdenv.mkDerivation (finalAttrs: {
   checkTarget = "check-all";
   requiredSystemFeatures = [ "big-parallel" ];
 
-  meta = with lib; {
+  meta = {
     description = "Collection of modular and reusable compiler and toolchain technologies";
     homepage = "https://github.com/llvm/llvm-project";
-    license = with licenses; [ ncsa ];
-    maintainers = with maintainers; [
+    changelog = "https://github.com/llvm/llvm-project/releases/tag/llvmorg-${finalAttrs.version}";
+    license = with lib.licenses; [ ncsa ];
+    maintainers = with lib.maintainers; [
       SomeoneSerge
       Madouura
     ];
-    platforms = with platforms; aarch64 ++ x86;
+    platforms = with lib.platforms; aarch64 ++ x86;
   };
 })
