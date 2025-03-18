From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.gpus: disable Compute Capability 10.0a, 10.1, 10.1a and 12.0a to save space
Date: Tue, 18 Mar 2025 08:19:41 +0000
Message-ID: <390885.patch.9cf78b87eafe@nixpkgs.nixlore.dev>
In-Reply-To: <390885@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885/commits/9cf78b87eafe30ff303a6a46a3ad7c3b9341caf5
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RTX 50{7,8,9}0 is Compute Capability 12.0
---
 pkgs/development/cuda-modules/gpus.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/gpus.nix b/pkgs/development/cuda-modules/gpus.nix
index e2b6b34b4c3d..a5466a2ef15f 100644
--- a/pkgs/development/cuda-modules/gpus.nix
+++ b/pkgs/development/cuda-modules/gpus.nix
@@ -26,6 +26,9 @@
 # Many thanks to Arnon Shimoni for maintaining a list of these architectures and capabilities.
 # Without your work, this would have been much more difficult.
 # https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
+#
+# https://en.wikipedia.org/wiki/CUDA#GPUs_supported
+
 [
   {
     # Tesla K40
@@ -55,7 +58,7 @@
     maxCudaVersion = null;
   }
   {
-    # Quadro M6000 , GeForce 900, GTX-970, GTX-980, GTX Titan X
+    # Quadro M6000, GeForce 900, GTX-970, GTX-980, GTX Titan X
     archName = "Maxwell";
     computeCapability = "5.2";
     isJetson = false;
@@ -199,7 +202,7 @@
     computeCapability = "10.0a";
     isJetson = false;
     minCudaVersion = "12.8";
-    dontDefaultAfter = null;
+    dontDefaultAfter = "12.0"; # disable to reduce size of OnnxRuntime and Torch CUDA binaries
     maxCudaVersion = null;
   }
   {
@@ -208,7 +211,7 @@
     computeCapability = "10.1";
     isJetson = false;
     minCudaVersion = "12.8";
-    dontDefaultAfter = null;
+    dontDefaultAfter = "12.0"; # disable to reduce size of OnnxRuntime and Torch CUDA binaries
     maxCudaVersion = null;
   }
   {
@@ -217,7 +220,7 @@
     computeCapability = "10.1a";
     isJetson = false;
     minCudaVersion = "12.8";
-    dontDefaultAfter = null;
+    dontDefaultAfter = "12.0"; # disable to reduce size of OnnxRuntime and Torch CUDA binaries
     maxCudaVersion = null;
   }
   {
@@ -235,7 +238,7 @@
     computeCapability = "12.0a";
     isJetson = false;
     minCudaVersion = "12.8";
-    dontDefaultAfter = null;
+    dontDefaultAfter = "12.0"; # disable to reduce size of OnnxRuntime and Torch CUDA binaries
     maxCudaVersion = null;
   }
 ]
