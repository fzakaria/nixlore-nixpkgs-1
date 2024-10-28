From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: openai-whisper-cpp with VULKAN support
Date: Mon, 28 Oct 2024 16:04:24 +0000
Message-ID: <349669.c2442004939@nixpkgs.nixlore.dev>
In-Reply-To: <349669@nixpkgs.nixlore.dev>
References: <349669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349669#issuecomment-2442004939
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodfersou try this
``` diff
@@ -15,6 +15,12 @@
 , autoAddDriverRunpath
 , cudaSupport ? config.cudaSupport
 , cudaPackages ? {}
+
+, vulkanSupport ? false
+, shaderc
+, vulkan-headers
+, vulkan-loader
+, pkg-config
 }:
 
 let
@@ -43,6 +49,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
       which
       makeWrapper
+      pkg-config
     ] ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
       autoAddDriverRunpath
@@ -60,7 +67,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cuda_cccl # provides nv/target
       cuda_cudart
       libcublas
-    ]);
+    ]) ++ lib.optionals vulkanSupport  [
+      shaderc
+      vulkan-headers
+      vulkan-loader
+  ];
 
   postPatch = let
     cudaOldStr = "-lcuda ";
@@ -76,6 +87,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     WHISPER_METAL_EMBED_LIBRARY = "1";
   } // lib.optionalAttrs cudaSupport {
     GGML_CUDA = "1";
+  } // lib.optionalAttrs vulkanSupport {
+    GGML_VULKAN = "1";
   };
 
   installPhase = ''

```
I tested it is working for [the latest commit](https://github.com/ggerganov/whisper.cpp/commit/c0ea41f6b2acdff034872ef39fe42b4e4da19a59). 
It does not work for v1.7.1 because of build issue, but [already fixed](https://github.com/ggerganov/whisper.cpp/pull/2485) in master branch.
I don't know how to make a pull request in this case because of the problematic latest version v1.7.1.
Maybe wait for v1.7.2, I don't know.
