From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 16:55:59 +0000
Message-ID: <383387.rc1964009314@nixpkgs.nixlore.dev>
In-Reply-To: <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964009314
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -187,24 +189,30 @@ goBuild {
> [...]
>      ''
> -      make ${dist_cmd} -j $NIX_BUILD_CORES
> +      cmake -B build \
> +        -DCMAKE_SKIP_BUILD_RPATH=ON \
> +        -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
> +        -DGGML_CPU_ALL_VARIANTS=ON  \
> +        -DAMDGPU_TARGETS="${builtins.concatStringsSep ";" rocmGpuTargets}" \
> +        -DCMAKE_CUDA_ARCHITECTURES="${builtins.concatStringsSep ";" nvccArches}"

Nitpick: I think we should pass the `AMDGPU_TARGETS` only when `enableRocm` is true and `CMAKE_CUDA_ARCHITECTURES` only when `enableCuda` is true?

What do you think?

I think otherwise we are dragging `cudaPackages` and `rocmPackages` always into the closure which we don't want to do.
