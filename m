From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 18:23:51 +0000
Message-ID: <383387.rc1964133258@nixpkgs.nixlore.dev>
In-Reply-To: <383387.rc1964047426@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.rc1964047426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964133258
X-GitHub-Login: Pleune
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

Looks like there is an upstream bug already, although I don't like their solution of disabling by default on linux, as they are working fine on x64:
https://github.com/ollama/ollama/issues/9139

Perhaps the best way forward is to just set this value based on `isAarch` and `isDarwin`
