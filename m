From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] video2x: init at 6.4.0
Date: Tue, 25 Feb 2025 16:22:41 +0000
Message-ID: <384665.c2682562399@nixpkgs.nixlore.dev>
In-Reply-To: <384665@nixpkgs.nixlore.dev>
References: <384665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384665#issuecomment-2682562399
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alper-han No worries, I totally get that! This one does seem a bit more complex with cmake, vulkan, and third-party dependencies—probably some patching too. It might be a good idea to start with simpler packages to get more comfortable.
> 
> That said, if you're not confident tackling this one right now, feel free to open a GitHub issue to request the package instead.
> 
> In case you want to give it another shot, here’s a starting point. It doesn’t compile on Darwin, but you might have better luck on Linux:
> 
>     * Pulled in all required dependencies (via Nix)
> 
>     * Symlinked dependencies we couldn’t fetch directly
> 
> 
> ```nix
> {
>   stdenv,
>   lib,
>   moltenvk,
>   fetchFromGitHub,
>   cmake,
>   pkg-config,
>   ffmpeg,
>   ncnn,
>   spdlog,
>   vulkan-headers,
>   vulkan-loader,
>   vulkan-tools,
>   shaderc,
>   glslang,
>   boost,
> }:
> let
>   librealcugan_ncnn_vulkan = fetchFromGitHub {
>     owner = "k4yt3x";
>     repo = "librealcugan-ncnn-vulkan";
>     rev = "d9c5a7eb4c8475af6110496c27c3d1f702f9b96a";
>     hash = "sha256-PPoAAjtIbA16u0n2S0Bn6NBd4LYAovqFf5jDyuN6gsE=";
>   };
>   librealesrgan-ncnn-vulkan = fetchFromGitHub {
>     owner = "k4yt3x";
>     repo = "librealesrgan-ncnn-vulkan";
>     rev = "c1f255524f79566c40866b38e5e65b40adf77eee";
>     hash = "sha256-0+oudxABQxwLHZFueoPkYlofUOzMUSd0dOhRXOdxrcA=";
>   };
>   librife-ncnn-vulkan = fetchFromGitHub {
>     owner = "k4yt3x";
>     repo = "librife-ncnn-vulkan";
>     rev = "3f7bcb44f38b2acda6fa5e575a6d12517ac16b94";
>     hash = "sha256-tlRLUSmPz4H81TGkvcEUsJeQbxi+CRaQhCKmUl0JZi4=";
>   };
> in
> stdenv.mkDerivation (finalAttrs: {
>   pname = "video2x";
>   version = "6.4.0";
> 
>   src = fetchFromGitHub {
>     owner = "k4yt3x";
>     repo = "video2x";
>     rev = "${finalAttrs.version}";
>     hash = "sha256-arl4+fr8CwSN/Frw1jYZpuNUAa7BfJ9ffopKdoUTRc4=";
>   };
> 
>   postUnpack = ''
>     # Use Nix dependencies instead
>     rm -rf source/third_party/*
>     ln -s ${librealcugan_ncnn_vulkan} source/third_party/librealcugan_ncnn_vulkan
>     ln -s ${librealesrgan-ncnn-vulkan} source/third_party/librealesrgan_ncnn_vulkan
>     ln -s ${librife-ncnn-vulkan} source/third_party/librife_ncnn_vulkan
>   '';
> 
>   nativeBuildInputs =
>     [
>       cmake
>       pkg-config
>       ffmpeg.dev
>       ncnn
>       spdlog
>       boost
>       vulkan-headers
>       vulkan-loader
>       vulkan-tools
>       shaderc
>       glslang
>     ]
>     ++ lib.optionals stdenv.hostPlatform.isDarwin [
>       moltenvk
>     ];
> 
>   meta = {
>     description = "AI-powered video upscaling tool";
>     changelog = "https://github.com/k4yt3x/video2x/releases/tag/${finalAttrs.version}/CHANGELOG.md";
>     homepage = "https://github.com/k4yt3x/video2x";
>     license = lib.licenses.agpl3Plus;
>     platforms = lib.platforms.unix;
>     mainProgram = "video2x";
>   };
> })
> ```
> 
> Also, I recommend reviewing the [Nixpkgs contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)—super helpful for future PRs.

I applied the necessary changes to compile from source as you wrote.

I am a beginner in using Git. I copied and pasted because it didn't look like a code suggestion.

Thank you for your help
@matteo-pacini
