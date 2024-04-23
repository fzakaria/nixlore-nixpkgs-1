From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/71] local-ai: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:45 +0000
Message-ID: <306172.patch.1edc98fa09de@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/1edc98fa09deeff5e9f81027cd80089e2e4ba523
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 84cb788ead4c..b1621690d698 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -84,6 +84,7 @@ let
     buildInputs = [ ]
       ++ lib.optionals with_cublas [ cuda_cccl cuda_cudart libcublas ]
       ++ lib.optionals with_clblas [ clblast ocl-icd opencl-headers ]
+      ++ lib.optionals with_cublas [ cuda_cudart libcublas ]
       ++ lib.optionals with_openblas [ openblas.dev ];
 
     nativeBuildInputs = [ cmake ]
@@ -330,8 +331,15 @@ let
     };
     buildFlags = [ "libstablediffusion.a" ];
     dontUseCmakeConfigure = true;
+    # Borrow from the CUDA setup hook to set the CMake flags needed by the Makefile
+    postPatch = ''
+      substituteInPlace Makefile \
+        --replace-fail \
+          'cmake ' \
+          'cmake -DCUDA_TOOLKIT_ROOT_DIR="$(CUDAToolkit_ROOT)" '
+    '';
     nativeBuildInputs = [ cmake ];
-    buildInputs = [ opencv ];
+    buildInputs = [ (lib.getOutput "cxxdev" opencv) ];
     env.NIX_CFLAGS_COMPILE = " -isystem ${opencv}/include/opencv4";
     installPhase = ''
       mkdir $out
@@ -451,7 +459,7 @@ let
       touch backend-assets/grpc/* backend-assets/util/* sources/**/lib*.a
     '';
 
-    buildInputs = [ ]
+    buildInputs = [ (lib.getOutput "cxxdev" opencv) ]
       ++ lib.optionals with_cublas [ cuda_cudart libcublas libcufft ]
       ++ lib.optionals with_clblas [ clblast ocl-icd opencl-headers ]
       ++ lib.optionals with_openblas [ openblas.dev ]
@@ -486,7 +494,6 @@ let
       "VERSION=v${version}"
       "BUILD_TYPE=${BUILD_TYPE}"
     ]
-    ++ lib.optional with_cublas "CUDA_LIBPATH=${cuda_cudart}/lib"
     ++ lib.optional with_tts "PIPER_CGO_CXXFLAGS=-DSPDLOG_FMT_EXTERNAL=1";
 
     buildPhase = ''
