From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: 2.24.2 -> 2.25.0
Date: Sat, 11 Jan 2025 13:07:03 +0000
Message-ID: <372926.patch.0f88c7f476d4@nixpkgs.nixlore.dev>
In-Reply-To: <372926@nixpkgs.nixlore.dev>
References: <372926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372926/commits/0f88c7f476d4e1e3738563ef643fc5f4d86c5932
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index e5125f67369b..17a7aa5d6a84 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -44,6 +44,8 @@
   ocl-icd,
   opencl-headers,
 
+  with_vulkan ? false,
+
   with_tinydream ? false, # do not compile with cublas
   ncnn,
 
@@ -65,6 +67,7 @@ let
         with_openblas
         with_cublas
         with_clblas
+        with_vulkan
       ]) <= 1;
     if with_openblas then
       "openblas"
@@ -138,6 +141,7 @@ let
         openclSupport = false;
         blasSupport = false;
         rpcSupport = true;
+        vulkanSupport = false;
       };
 
   llama-cpp-grpc =
@@ -147,8 +151,8 @@ let
         src = fetchFromGitHub {
           owner = "ggerganov";
           repo = "llama.cpp";
-          rev = "26a8406ba9198eb6fdd8329fa717555b4f77f05f";
-          hash = "sha256-WFkg4ZhL5x55JdeFmAGBFKjWd31XyfGPtQkn+9b7GF4=";
+          rev = "ba8a1f9c5b675459c55a83e3f97f10df3a66c788";
+          hash = "sha256-YunQh1760AcknBFwHc6uMZJ7V4OzEAKiwB9HBH1n4bc=";
           fetchSubmodules = true;
         };
         postPatch =
@@ -185,6 +189,7 @@ let
         rocmSupport = false;
         openclSupport = with_clblas;
         blasSupport = with_openblas;
+        vulkanSupport = with_vulkan;
       };
 
   espeak-ng' = espeak-ng.overrideAttrs (self: {
@@ -404,8 +409,8 @@ let
     src = fetchFromGitHub {
       owner = "leejet";
       repo = "stable-diffusion.cpp";
-      rev = "4570715727f35e5a07a76796d823824c8f42206c";
-      hash = "sha256-1w7OokrQflasvauDEADLDJf2530m5a7WP+X1KgwxCks=";
+      rev = "dcf91f9e0f2cbf9da472ee2a556751ed4bab2d2a";
+      hash = "sha256-NHIjLZNfx9G6olp0VWBthuf7jIQC/qVRw6q9A6H866E=";
       fetchSubmodules = true;
     };
     installPhase = ''
@@ -433,12 +438,12 @@ let
       stdenv;
 
   pname = "local-ai";
-  version = "2.24.2";
+  version = "2.25.0";
   src = fetchFromGitHub {
     owner = "go-skynet";
     repo = "LocalAI";
     rev = "v${version}";
-    hash = "sha256-nJYeNwx6G3WhrTZYi1yoPzYtofx1H7bTkK0T9ld5wcE=";
+    hash = "sha256-y0Pj74A2t5DpfI/tCEnV/w2zHLDZzXLJtgFLgng4MFw=";
   };
 
   prepare-sources =
@@ -462,7 +467,7 @@ let
   self = buildGo123Module.override { stdenv = effectiveStdenv; } {
     inherit pname version src;
 
-    vendorHash = "sha256-QmOoICJ11SY8xXE0g1+1mWRUZ3kQPtCcpM6aZiBkHQ0=";
+    vendorHash = "sha256-5xWrPsQwmGIA2k8OFR9OH3BeCUvLETygViWEOIRgjB0=";
 
     env.NIX_CFLAGS_COMPILE = lib.optionalString with_stablediffusion " -isystem ${opencv}/include/opencv4";
 
@@ -626,6 +631,7 @@ let
       inherit
         with_cublas
         with_openblas
+        with_vulkan
         with_tts
         with_stablediffusion
         with_tinydream
