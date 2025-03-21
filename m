From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: drop clover
Date: Fri, 21 Mar 2025 06:42:02 +0000
Message-ID: <391743.patch.f9691c4d682c@nixpkgs.nixlore.dev>
In-Reply-To: <391743@nixpkgs.nixlore.dev>
References: <391743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391743/commits/f9691c4d682c5073d4e60196a223d2335bd0aa75
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's officially deprecated now, and Rusticl is both faster and more compatible.
---
 pkgs/development/libraries/mesa/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c636a32cf13f..14f98cb9d407 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -215,9 +215,6 @@ in stdenv.mkDerivation {
     # Required for OpenCL
     (lib.mesonOption "clang-libdir" "${lib.getLib llvmPackages.clang-unwrapped}/lib")
 
-    # Clover, old OpenCL frontend
-    (lib.mesonOption "gallium-opencl" "icd")
-
     # Rusticl, new OpenCL frontend
     (lib.mesonBool "gallium-rusticl" true)
 
@@ -321,9 +318,8 @@ in stdenv.mkDerivation {
     moveToOutput bin/vtn_bindgen $cross_tools
 
     moveToOutput "lib/lib*OpenCL*" $opencl
-    # Construct our own .icd files that contain absolute paths.
+    # Construct our own .icd file that contains an absolute path.
     mkdir -p $opencl/etc/OpenCL/vendors/
-    echo $opencl/lib/libMesaOpenCL.so > $opencl/etc/OpenCL/vendors/mesa.icd
     echo $opencl/lib/libRusticlOpenCL.so > $opencl/etc/OpenCL/vendors/rusticl.icd
 
     moveToOutput bin/spirv2dxil $spirv2dxil
