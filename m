From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ollama: shrink cuda buildEnv
Date: Thu, 04 Jul 2024 20:21:23 +0000
Message-ID: <324659.patch.11e724af99bd@nixpkgs.nixlore.dev>
In-Reply-To: <324659@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659/commits/11e724af99bd63ab72129d5ccd8c54559b45737d
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 31edc28dc8fa..038ad0e90d9c 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -103,12 +103,12 @@ let
     paths = rocmLibs ++ [ rocmClang ];
   };
 
-  cudaToolkit = buildEnv {
-    name = "cuda-merged";
+  # Only used to copy the DSOs into payloads (redundant with Nix, only increases the closure size):
+  # https://github.com/ollama/ollama/blob/4d71c559b21ec9207a328b824ce534bdbaf59f2d/llm/generate/gen_linux.sh#L188-L205
+  cudaSharedLibs = buildEnv {
+    name = "cuda-shared-libs";
     paths = [
-      (lib.getBin (cudaPackages.cuda_nvcc.__spliced.buildHost or cudaPackages.cuda_nvcc))
       (lib.getLib cudaPackages.cuda_cudart)
-      (lib.getOutput "static" cudaPackages.cuda_cudart)
       (lib.getLib cudaPackages.libcublas)
     ];
   };
@@ -145,7 +145,7 @@ goBuild ((lib.optionalAttrs enableRocm {
   ROCM_PATH = rocmPath;
   CLBlast_DIR = "${clblast}/lib/cmake/CLBlast";
 }) // (lib.optionalAttrs enableCuda {
-  CUDA_LIB_DIR = "${cudaToolkit}/lib";
+  CUDA_LIB_DIR = "${cudaSharedLibs}/lib";
 }) // {
   inherit pname version src vendorHash;
 
