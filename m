From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cupy: use CuDNN 8
Date: Sat, 03 Aug 2024 08:17:28 +0000
Message-ID: <331942.patch.45892b6ec142@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942/commits/45892b6ec142eaf300d777926983a433b5842c88
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CuDNN 9 is not supported:
https://github.com/cupy/cupy/issues/8215
---
 pkgs/development/python-modules/cupy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 8435c1e988dd..6abfb273fcb5 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  inherit (cudaPackages) cudnn cutensor nccl;
+  inherit (cudaPackages) cudnn_8_9 cutensor nccl;
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
       cuda_cudart
@@ -83,7 +83,9 @@ buildPythonPackage rec {
 
   buildInputs = [
     cudatoolkit-joined
-    cudnn
+    # CuDNN 9 is not supported:
+    # https://github.com/cupy/cupy/issues/8215
+    cudnn_8_9
     cutensor
     nccl
   ];
