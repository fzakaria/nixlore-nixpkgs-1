From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 15:05:56 +0000
Message-ID: <373234.rc1918723903@nixpkgs.nixlore.dev>
In-Reply-To: <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918723903
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -129,7 +131,7 @@ let
>    wrapperArgs = builtins.concatStringsSep " " wrapperOptions;
>  
>    goBuild =
> -    if enableCuda then buildGoModule.override { stdenv = overrideCC stdenv gcc12; } else buildGoModule;
> +    if enableGPU then buildGoModule.override { stdenv = overrideCC stdenv gcc12; } else buildGoModule;

Unless something changed since I originally added this (if I remember correctly, because `cudaPackages.cuda_nvcc` required a non-default version of gcc, I think a newer version), then this change is incorrect and should be reverted.

If something did change, what, and why should the version of gcc now be overridden when building for ROCm as well as CUDA?
