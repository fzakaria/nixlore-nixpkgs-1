From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realesrgan-ncnn-vulkan: fix build for glslang 14.1.0
Date: Sat, 23 Mar 2024 21:07:23 +0000
Message-ID: <297349.c2016603130@nixpkgs.nixlore.dev>
In-Reply-To: <297349@nixpkgs.nixlore.dev>
References: <297349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297349#issuecomment-2016603130
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue running nixpkgs-review on https://github.com/NixOS/nixpkgs/pull/298437. Is it possible to add the following patch to fix building on Darwin as well? I applied it to this PR and confirmed it built.

```patch
diff --git a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
index c7f9817326b8..a1b377fd9503 100644
--- a/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
+++ b/pkgs/tools/graphics/realesrgan-ncnn-vulkan/default.nix
@@ -55,7 +53,7 @@ stdenv.mkDerivation rec {
     cp -r ${models}/models $out/share
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.isLinux ''
     patchelf $out/bin/realesrgan-ncnn-vulkan --add-needed libvulkan.so
   '';
 
```
