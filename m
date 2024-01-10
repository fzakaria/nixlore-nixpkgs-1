From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/34] cudaPackages.nccl: remove unneeded makeFlags, specify splicing, and enable structuredAttrs
Date: Wed, 10 Jan 2024 02:37:10 +0000
Message-ID: <279952.patch.b340c3ff8811@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/b340c3ff8811e2a11f596a5343a3d30160196559
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cuda-modules/nccl/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/nccl/default.nix b/pkgs/development/cuda-modules/nccl/default.nix
index e3d10b79386f..f7a3f78b9bd1 100644
--- a/pkgs/development/cuda-modules/nccl/default.nix
+++ b/pkgs/development/cuda-modules/nccl/default.nix
@@ -35,6 +35,7 @@ backendStdenv.mkDerivation (
     };
 
     strictDeps = true;
+    __structuredAttrs = true;
 
     outputs = [
       "out"
@@ -66,22 +67,20 @@ backendStdenv.mkDerivation (
 
     preConfigure = ''
       patchShebangs ./src/device/generate.py
-      makeFlagsArray+=(
-        "NVCC_GENCODE=${lib.concatStringsSep " " cudaFlags.gencode}"
-      )
     '';
 
+    # NOTE(@connorbaker): When referencing packages, make sure to use the spliced version corresponding to
+    # buildPackages instead of pkgs (the default).
     makeFlags =
-      ["PREFIX=$(out)"]
+      [
+        "PREFIX=$(out)"
+        "NVCC_GENCODE=${lib.concatStringsSep " " cudaFlags.gencode}"
+      ]
       ++ lib.optionals (lib.versionOlder cudaVersion "11.4") [
-        "CUDA_HOME=${cudatoolkit}"
-        "CUDA_LIB=${lib.getLib cudatoolkit}/lib"
-        "CUDA_INC=${lib.getDev cudatoolkit}/include"
+        "CUDA_HOME=${cudatoolkit.__spliced.buildHost or cudatoolkit}"
       ]
       ++ lib.optionals (lib.versionAtLeast cudaVersion "11.4") [
-        "CUDA_HOME=${cuda_nvcc}"
-        "CUDA_LIB=${lib.getLib cuda_cudart}/lib"
-        "CUDA_INC=${lib.getDev cuda_cudart}/include"
+        "CUDA_HOME=${cuda_nvcc.__spliced.buildHost or cuda_nvcc}"
       ];
 
     enableParallelBuilding = true;
