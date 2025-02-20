From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 18:03:42 +0000
Message-ID: <383387.rc1964107021@nixpkgs.nixlore.dev>
In-Reply-To: <383387.rc1964047426@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.rc1964047426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964107021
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

https://github.com/ollama/ollama/blob/f8453e9d4a15f5f54b610993e8647d252cb65626/CMakeLists.txt#L27

I came across this in the ollama docs, but it looks like I shouldn't have included this at all. But, even removing this line, cross-compiling for aarch64 enables this as `CMAKE_SYSTEM_PROCESSOR` is `x86_64`, causing the wrong targets to get enabled.

Build log of `nix build .#pkgsCross.aarch64-multiplatform.ollama`:

```
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- Including CPU backend
-- x86 detected
-- Adding CPU backend variant ggml-cpu: -msse4.2 GGML_SSE42
```

Is there a better way to test other systems than with `pkgsCross`? Thanks again, I am definitely still new to nix.
