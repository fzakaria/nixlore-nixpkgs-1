From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: Migrate to new CUDA modules
Date: Wed, 29 Jan 2025 00:34:04 +0000
Message-ID: <377652.patch.7153dda83d06@nixpkgs.nixlore.dev>
In-Reply-To: <377652@nixpkgs.nixlore.dev>
References: <377652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377652/commits/7153dda83d068adbd492c72cd3dc4f0b8656b1ee
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index 204d6777b0c4..96cd6c82f18c 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -59,10 +59,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (backend == "eigen") [ eigen ]
     ++ lib.optionals (backend == "cuda") [
       cudaPackages.cudnn
-      cudaPackages.cudatoolkit
+      cudaPackages.cuda_cudart
     ]
     ++ lib.optionals (backend == "tensorrt") [
-      cudaPackages.cudatoolkit
+      cudaPackages.cuda_cudart
       cudaPackages.tensorrt
     ]
     ++ lib.optionals (backend == "opencl") [
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
       cd cpp/
     ''
     + lib.optionalString (backend == "cuda" || backend == "tensorrt") ''
-      export CUDA_PATH="${cudaPackages.cudatoolkit}"
+      export CUDA_PATH="${cudaPackages.cuda_nvcc}"
       export EXTRA_LDFLAGS="-L/run/opengl-driver/lib"
     '';
 
