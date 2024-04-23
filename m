From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/71] python3Packages.onnxruntime: CUDA fixups
Date: Tue, 23 Apr 2024 03:55:03 +0000
Message-ID: <306172.patch.c4fd6d026df3@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/c4fd6d026df36e466d7abf8b02b189cfc4577739
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxruntime/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index c0227ee831f0..98985d9306fb 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -57,7 +57,8 @@ buildPythonPackage {
         libcublas # libcublasLt.so.XX libcublas.so.XX
         libcurand # libcurand.so.XX
         libcufft # libcufft.so.XX
-        cudnn # libcudnn.soXX
+        # NOTE: As of release 1.16.3, this package is incompatible with CUDNN 9.x
+        cudnn_8 # libcudnn.soXX
         cuda_cudart # libcudart.so.XX
         nccl # libnccl.so.XX
       ]
