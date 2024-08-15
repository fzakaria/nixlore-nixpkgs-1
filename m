From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 15 Aug 2024 08:09:57 +0000
Message-ID: <316975.rc1718101121@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1718101121
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    avahi
> +    boost
> +    cli11
> +    eigen
> +    ffmpeg
> +    freetype
> +    glm
> +    glslang

You need to move `glslang` to `nativeBuildInputs` to fix the build failure.

`glslangValidator` is used during configure/build time by Monado so to facilitate cross compiling it needs to be a native build input.

```diff
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 59a8a15d45e6..6c1241c5e2e4 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     git
+    glslang
     pkg-config
     python3
   ] ++ lib.optionals cudaSupport [ autoAddDriverRunpath ];
@@ -97,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     freetype
     glm
-    glslang
     harfbuzz
     libdrm
     libGL
```
