From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Wed, 15 Jan 2025 21:32:11 +0000
Message-ID: <373234.rc1917361145@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1917355081@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1917355081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1917361145
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,13 +201,20 @@ goBuild {
>        make ${dist_cmd} -j $NIX_BUILD_CORES
>      '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # copy libggml_*.so and runners into lib
> +    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> +    mkdir -p $out/lib
> +    cp -r dist/*/lib/* $out/lib/

i did not build anything, the comment https://github.com/NixOS/nixpkgs/pull/373234#issuecomment-2592206820 is from @GaetanLepage

it seems no rocm, only cuda - what is broken is vanilla ollama, not ollama-cuda

https://github.com/user-attachments/assets/3e6f3e06-37cd-4812-89e3-b6c4f1a9a8b3
