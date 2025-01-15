From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Wed, 15 Jan 2025 22:49:09 +0000
Message-ID: <373234.rc1917435315@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1917355081@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1917355081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1917435315
X-GitHub-Login: mastoca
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

I don't have the power to make the changes here, but if you see https://github.com/abysssol/ollama-flake/pull/17 Following abysssol's suggestion to  use `(enableRocm || enableCuda)` instead of `stdenv.hostPlatform.isLinux`  may resolve this.
