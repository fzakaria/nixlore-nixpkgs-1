From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] tiny-cuda-nn: prune runtime closure
Date: Sat, 06 Jan 2024 10:47:02 +0000
Message-ID: <279139.patch.ee3152687e30@nixpkgs.nixlore.dev>
In-Reply-To: <279139@nixpkgs.nixlore.dev>
References: <279139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279139/commits/ee3152687e30e227fe0d33e4ce3f45f8a88be309
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18a2e518cdcef0764cfd7a96c39fdc0e7874e9fd)
---
 .../libraries/science/math/tiny-cuda-nn/default.nix  | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
index b613b112b2a8..2036c4c86253 100644
--- a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
+++ b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
@@ -14,11 +14,15 @@
   inherit (cudaPackages) backendStdenv cudaFlags;
 
   cuda-common-redist = with cudaPackages; [
-    cuda_cudart # cuda_runtime.h
+    cuda_cudart.dev # cuda_runtime.h
+    cuda_cudart.lib
     cuda_cccl.dev # <nv/target>
-    libcublas # cublas_v2.h
-    libcusolver # cusolverDn.h
-    libcusparse # cusparse.h
+    libcublas.dev # cublas_v2.h
+    libcublas.lib
+    libcusolver.dev # cusolverDn.h
+    libcusolver.lib
+    libcusparse.dev # cusparse.h
+    libcusparse.lib
   ];
 
   cuda-native-redist = symlinkJoin {
