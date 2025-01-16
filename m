From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 18:09:21 +0000
Message-ID: <373234.rc1918986988@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1918967541@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1918967541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918986988
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,6 +199,14 @@ goBuild {
> [...]
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # copy libggml_*.so and runners into lib
> +    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> +    mkdir -p $out/lib
> +    # on some architectures there are no files matching dist/*/lib/*
> +    cp -r dist/*/lib/* $out/lib/ || :
> +  '';

I agree that using `postInstall = lib.optionalString (stdenv.hostPlatform.isx86 || enableRocm || enableCuda) ''` is a good idea.

I tried the build on x86_64-darwin and it produces `cpu_avx{,2}` runners too, so ACK from my side.
