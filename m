From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-whisper-cpp: use impure native optimizations
Date: Fri, 22 Nov 2024 15:56:11 +0000
Message-ID: <358174.patch.66d3663085c3@nixpkgs.nixlore.dev>
In-Reply-To: <358174@nixpkgs.nixlore.dev>
References: <358174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358174/commits/66d3663085c33a73ac551ca12f514bfae1f6ff90
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/openai-whisper-cpp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
index a041635746b4..878f68c443a7 100644
--- a/pkgs/tools/audio/openai-whisper-cpp/default.nix
+++ b/pkgs/tools/audio/openai-whisper-cpp/default.nix
@@ -7,6 +7,7 @@
 , which
 , Accelerate
 , CoreGraphics
+, impureUseNativeOptimizations
 , CoreML
 , CoreVideo
 , MetalKit
@@ -21,7 +22,7 @@ let
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
   # cuda imposes an upper bound on the gcc version, e.g. the latest gcc compatible with cudaPackages_11 is gcc11
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else impureUseNativeOptimizations stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
@@ -62,6 +63,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       libcublas
     ]);
 
+  enableParallelBuilding = true;
+
   postPatch = let
     cudaOldStr = "-lcuda ";
     cudaNewStr = "-lcuda -L${cudaPackages.cuda_cudart}/lib/stubs ";
