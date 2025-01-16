From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 18:10:16 +0000
Message-ID: <373234.rc1918987990@nixpkgs.nixlore.dev>
In-Reply-To: <373234.rc1918967541@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.rc1918967541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918987990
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

@liberodark - can you please commit the first suggestion using `postInstall = lib.optionalString (stdenv.hostPlatform.isx86 || enableRocm || enableCuda) ''` and then we will merge? Thank you!
