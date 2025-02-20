From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 17:20:43 +0000
Message-ID: <383387.rc1964047426@nixpkgs.nixlore.dev>
In-Reply-To: <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964047426
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -187,24 +189,30 @@ goBuild {
> [...]
>      in
> -    # build llama.cpp libraries for ollama
>      ''
> -      make ${dist_cmd} -j $NIX_BUILD_CORES
> +      cmake -B build \
> +        -DCMAKE_SKIP_BUILD_RPATH=ON \
> +        -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
> +        -DGGML_CPU_ALL_VARIANTS=ON  \

I think this should be `ON` only on `stdenv.hostPlatform.isx86_64` and `OFF` on other platforms,

otherwise this fails with build errors.
