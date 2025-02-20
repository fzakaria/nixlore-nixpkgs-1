From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 19:34:25 +0000
Message-ID: <383387.rc1964225569@nixpkgs.nixlore.dev>
In-Reply-To: <383387.rc1964047426@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.rc1964047426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964225569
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

Alright, After fixing the ggml backends, that lead to another bug where `-msse` flags were being set for the aarch64 builds, due to cmake having the wrong `CMAKE_HOST_PROCESSOR` set. See [here](https://github.com/ollama/ollama/blob/f8453e9d4a15f5f54b610993e8647d252cb65626/ml/backend/ggml/ggml/src/ggml-cpu/CMakeLists.txt#L163). I believe this is because I'm calling cmake manually, to the normal cmakeFlags are not being applied, I think from [here](https://github.com/NixOS/nixpkgs/blob/778d2025a152d5b39abc5b33bdc64ffbd5cbdbb8/pkgs/build-support/lib/cmake.nix#L4).

I would like to note that the cross-compilation previously was also broken in a similar way.

I've added this flag, as well as `CMAKE_SYSTEM_NAME` so that CMake listens to the first option.

This lead to one more error:

```
       > -- Adding CPU backend variant ggml-cpu:
       > CMake Error at CMakeLists.txt:60 (install):
       >   install TARGETS RUNTIME_DEPENDENCIES is not supported when cross-compiling.
```

But this should not be needed, so I have also patched out the offending `install()`s

Now I am able to successfully build for `pkgsCross.aarch64-multiplatform.ollama`. Regular x86 ollama is still running for me fine and with alderlake specific accelerations, and I am now waiting for the cuda/rocm builds to finish (it takes a few hours on my system). If you are able to test an aarch64 build to see if it functions properly, that would be awesome.
