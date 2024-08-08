From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Thu, 08 Aug 2024 13:54:28 +0000
Message-ID: <308097.c2275895082@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2275895082
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About this, cudatoolkit might be needed for that to work. Maybe adding it as a dependency (if cudaSupport is enabled) could fix this? Wivrn [needs it](https://github.com/NixOS/nixpkgs/pull/316975/files#diff-0b0f2e2eaf79f3668b729c443bdee7d508318ed400fe5659c324434bca9fccb5R120), so this might be the case on ALVR too

Thanks, this is a good pointer. Sadly, no luck yet.

ALVR seemingly does not use CUDA directly, only through ffmpeg. They compile their ffmpeg [with some special flags](https://github.com/alvr-org/ALVR/blob/0f42522e881a5d81a93806c2990e3a0d6ca0989b/alvr/xtask/src/dependencies.rs#L254-L264), which I tried to apply to the derivation:

Attempt to fix CUDA
```diff
diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 6f7ebced0b26..2e44a7c626e5 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -9,6 +9,7 @@
   alsa-lib,
   brotli,
   bzip2,
+  cudaPackages,
   ffmpeg,
   jack2,
   lame,
@@ -37,6 +38,26 @@
   xvidcore,
 }:
 
+let
+  ffmpeg' = (ffmpeg.override {
+    withCuda = true;
+    withCudaLLVM = false;
+  }).overrideAttrs (old: {
+    doCheck = false; # TODO: remove
+    buildInputs = old.buildInputs ++ (with cudaPackages; [ cuda_cudart cuda_nvcc libnpp ]);
+    nativeBuildInputs = old.nativeBuildInputs ++ (with cudaPackages; [ cuda_cudart cuda_nvcc libnpp ]);
+    preConfigure = ''
+      configureFlagsArray+=(
+        "--enable-nonfree"
+        "--enable-cuda-nvcc"
+        "--enable-libnpp"
+        "--nvccflags=-gencode arch=compute_52,code=sm_52 -O2"
+        "--logfile=/dev/stderr"
+      )
+      ${old.preConfigure or ""}
+    '';
+  });
+in
 rustPlatform.buildRustPackage rec {
   pname = "alvr";
   version = "20.9.1";
@@ -60,7 +81,7 @@ rustPlatform.buildRustPackage rec {
   patches = [
     (substituteAll {
       src = ./fix-finding-libs.patch;
-      ffmpeg = lib.getDev ffmpeg;
+      ffmpeg = lib.getDev ffmpeg';
       x264 = lib.getDev x264;
     })
   ];
@@ -94,7 +115,8 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
     brotli
     bzip2
-    ffmpeg
+    cudaPackages.libnpp
+    ffmpeg'
     jack2
     lame
     libX11
```
but I'm still getting the same error when using the hardware encoder :pensive:

---

As long as we don't figure out how to make NVENC work, I would be in favor of keeping an AppImage-based `alvr-bin` as an option (in addition to the source based package). I am willing to be added as a maintainer of that, in the sense that I can test basic functionality of version bumps with my PC + headset.
