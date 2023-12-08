From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/38] tiny-cuda-nn: cuda_cccl required with the newer cuda
Date: Fri, 08 Dec 2023 23:52:49 +0000
Message-ID: <273040.patch.a2bd1af51781@nixpkgs.nixlore.dev>
In-Reply-To: <273040@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040/commits/a2bd1af51781e994605915d66f6be55cf1e0d190
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9635cfa4d659ca652ab4c400988d6c8b1e453c0)
---
 pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
index d046c6864539..b613b112b2a8 100644
--- a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
+++ b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
@@ -15,6 +15,7 @@
 
   cuda-common-redist = with cudaPackages; [
     cuda_cudart # cuda_runtime.h
+    cuda_cccl.dev # <nv/target>
     libcublas # cublas_v2.h
     libcusolver # cusolverDn.h
     libcusparse # cusparse.h
