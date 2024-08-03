From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cupy: consume cudnn8 as part of the package set
Date: Sat, 03 Aug 2024 08:17:29 +0000
Message-ID: <331942.patch.028f81c304e7@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942/commits/028f81c304e7479cb455ff771b853ad6fe15b1e3
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes overrides easier to write
---
 pkgs/development/python-modules/cupy/default.nix |  6 ++----
 pkgs/top-level/python-packages.nix               | 10 ++++++++--
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 6abfb273fcb5..8435c1e988dd 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  inherit (cudaPackages) cudnn_8_9 cutensor nccl;
+  inherit (cudaPackages) cudnn cutensor nccl;
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
       cuda_cudart
@@ -83,9 +83,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     cudatoolkit-joined
-    # CuDNN 9 is not supported:
-    # https://github.com/cupy/cupy/issues/8215
-    cudnn_8_9
+    cudnn
     cutensor
     nccl
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e03d18b47b2f..5583c4f20a24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2692,8 +2692,14 @@ self: super: with self; {
 
   cufflinks = callPackage ../development/python-modules/cufflinks { };
 
-  # cupy 12.2.0 possibly incompatible with cutensor 2.0 that comes with cudaPackages_12
-  cupy = callPackage ../development/python-modules/cupy { cudaPackages = pkgs.cudaPackages_11; };
+  cupy = callPackage ../development/python-modules/cupy {
+    # cupy 12.2.0 possibly incompatible with cutensor 2.0 that comes with cudaPackages_12
+    cudaPackages = pkgs.cudaPackages_11.overrideScope (cu-fi: _: {
+      # CuDNN 9 is not supported:
+      # https://github.com/cupy/cupy/issues/8215
+      cudnn = cu-fi.cudnn_8_9;
+    });
+  };
 
   curio = callPackage ../development/python-modules/curio { };
 
