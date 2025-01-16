From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 20:53:07 +0000
Message-ID: <373234.rc1919182183@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1919130465@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1919130465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1919182183
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,13 @@ goBuild {
> [...]
>      '';
>  
> +  postInstall = lib.optionalString (stdenv.hostPlatform.isx86 || enableRocm || enableCuda) ''
> +    # copy libggml_*.so and runners into lib
> +    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> +    mkdir -p $out/lib
> +    cp -r dist/*/lib/* $out/lib/
> +  '';

> My only lingering worry is that devices like Jetson have Cuda and aarch64.

The condition `(stdenv.hostPlatform.isx86 || enableRocm || enableCuda)` only contains `||` (or), not `&&` (and), so it should work fine if CUDA is requested on ARM (as long as ollama and llama-cpp correctly support that combination). However, `enableCuda` does require Linux; most programs aren't designed to run on bare metal, though, so that's probably not especially notable.
