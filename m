From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.tensorrt: 10.3.0.26 -> 10.8.0.43
Date: Sat, 01 Mar 2025 16:52:45 +0000
Message-ID: <386143.patch.1609398c9def@nixpkgs.nixlore.dev>
In-Reply-To: <386143@nixpkgs.nixlore.dev>
References: <386143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386143/commits/1609398c9def5a31bb7951c284cf21f45b981b39
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ fix build failure because of the broken symlinks
  (applies for both 10.3 and 10.8)
---
 .../cuda-modules/tensorrt/fixup.nix           |  5 +++++
 .../cuda-modules/tensorrt/releases.nix        | 20 ++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/tensorrt/fixup.nix b/pkgs/development/cuda-modules/tensorrt/fixup.nix
index aab6d8f32079..25650d60e624 100644
--- a/pkgs/development/cuda-modules/tensorrt/fixup.nix
+++ b/pkgs/development/cuda-modules/tensorrt/fixup.nix
@@ -75,6 +75,11 @@ finalAttrs: prevAttrs: {
         rm "$dir"
         mv "targets/${targetArch}/$dir" "$dir"
       done
+
+      # Remove broken symlinks
+      for dir in include samples; do
+        rm "targets/${targetArch}/$dir" || :
+      done
     '';
 
   # Tell autoPatchelf about runtime dependencies.
diff --git a/pkgs/development/cuda-modules/tensorrt/releases.nix b/pkgs/development/cuda-modules/tensorrt/releases.nix
index c42218eebe96..13c7c1a10c32 100644
--- a/pkgs/development/cuda-modules/tensorrt/releases.nix
+++ b/pkgs/development/cuda-modules/tensorrt/releases.nix
@@ -1,4 +1,6 @@
-# NOTE: Check https://developer.nvidia.com/nvidia-tensorrt-8x-download.
+# NOTE: Check https://developer.nvidia.com/nvidia-tensorrt-8x-download
+#             https://developer.nvidia.com/nvidia-tensorrt-10x-download
+
 # Version policy is to keep the latest minor release for each major release.
 {
   tensorrt.releases = {
@@ -109,6 +111,22 @@
         filename = "TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz";
         hash = "sha256-rf8c1avl2HATgGFyNR5Y/QJOW/D8YdSe9LhM047ZkIE=";
       }
+      {
+        version = "10.8.0.43";
+        minCudaVersion = "11.0";
+        maxCudaVersion = "11.8";
+        cudnnVersion = "8.9";
+        filename = "TensorRT-10.8.0.43.Linux.x86_64-gnu.cuda-11.8.tar.gz";
+        hash = "sha256-ZhdJ9ZUanOSQ3TbKNEIvS+fHLQ+TXZ+SdrUL4UiER+k=";
+      }
+      {
+        version = "10.8.0.43";
+        minCudaVersion = "12.0";
+        maxCudaVersion = "12.8";
+        cudnnVersion = "9.7";
+        filename = "TensorRT-10.8.0.43.Linux.x86_64-gnu.cuda-12.8.tar.gz";
+        hash = "sha256-V31tivU4FTQUuYZ8ZmtPZYUvwusefA6jogbl+vvH1J4=";
+      }
     ];
   };
 }
