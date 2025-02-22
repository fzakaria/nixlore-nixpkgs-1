From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] rocmPackages_6: remove 2-stage composable_kernel unpacking
Date: Sat, 22 Feb 2025 05:55:56 +0000
Message-ID: <384159.patch.f68349dab166@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/f68349dab16637b600b1f4b1335663c99b5f7763
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../6/composable_kernel/ck4inductor.nix       |  4 +--
 .../6/composable_kernel/unpack.nix            | 29 -------------------
 pkgs/development/rocm-modules/6/default.nix   |  7 ++---
 3 files changed, 4 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/6/composable_kernel/unpack.nix

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
index cdc27a280856..583c5cbfc5dd 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/ck4inductor.nix
@@ -1,7 +1,7 @@
 {
   buildPythonPackage,
   python,
-  composable_kernel_build,
+  composable_kernel,
   lib,
   setuptools,
   setuptools-scm,
@@ -15,7 +15,7 @@ buildPythonPackage {
     setuptools-scm
   ];
   version = "6.4.0";
-  inherit (composable_kernel_build) src;
+  inherit (composable_kernel) src;
   pythonImportsCheck = [
     "ck4inductor"
     "ck4inductor.universal_gemm.gen_instances"
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix b/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix
deleted file mode 100644
index c0e40e16965f..000000000000
--- a/pkgs/development/rocm-modules/6/composable_kernel/unpack.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  runCommandLocal,
-  composable_kernel_build,
-  ck4inductor,
-  zstd,
-}:
-let
-  ck = composable_kernel_build;
-in
-runCommandLocal "unpack-${ck.pname}"
-  {
-    nativeBuildInputs = [ zstd ];
-    inherit (ck) meta;
-  }
-  ''
-    mkdir -p $out
-    cp -r --no-preserve=mode ${ck}/* $out
-    for zs in $out/lib/libdevice_*_operations.a.zst; do
-      zstd -dv --rm "$zs" -o "''${zs/.zst}"
-    done
-    substituteInPlace $out/lib/cmake/composable_kernel/*.cmake \
-      --replace "${ck}" "$out"
-    cp -r --no-preserve=mode ${ck4inductor}/* $out/
-
-    if [ ! -e $out/lib/python3.12/site-packages/ck4inductor/library/src/tensor_operation_instance/gpu/gemm_universal ]; then
-      echo "Missing gemm_universal at expected path for pytorch CK backend"
-      exit 1
-    fi
-  ''
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index a0fce5e56397..41ef272eab7d 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -173,12 +173,9 @@ let
 
       # hipTensor - Only supports GFX9
 
-      composable_kernel_build = self.callPackage ./composable_kernel { };
-
-      # FIXME: we have compressed code objects now, may be able to skip two stages?
-      composable_kernel = self.callPackage ./composable_kernel/unpack.nix { };
+      composable_kernel = self.callPackage ./composable_kernel { };
       ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
-        inherit (self) composable_kernel_build;
+        inherit (self) composable_kernel;
         inherit (llvm) rocm-merged-llvm;
       };
 
