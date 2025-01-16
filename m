From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 17:52:13 +0000
Message-ID: <373234.rc1918967541@nixpkgs.nixlore.dev>
In-Reply-To: <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918967541
X-GitHub-Login: abysssol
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

I still don't think this looks right to me; I think it can be improved.

As @lunnova mentioned [here](https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1917568077) (and [here](https://github.com/NixOS/nixpkgs/pull/373924#discussion_r1917072576)), there are libraries and runners that are present on CPU builds for `avx` and `avx2`, which as far as I understand are specific to the x86 architecture. Thus, it appears that the three possible situations that there would be runners (currently, it could change in the future) are ROCm, CUDA, and x86 CPU builds. Thus, it seems the script condition should test for those.

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform.isx86 || enableRocm || enableCuda) ''
    # copy libggml_*.so and runners into lib
    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
    mkdir -p $out/lib
    cp -r dist/*/lib/* $out/lib/
  '';
```

Otherwise, it seems entirely unnecessary to make the script optional at all, since `stdenv.hostPlatform.isLinux` doesn't accurately represent the only situations when the script should be run. Since the current strategy seems to be to just silence the error, the script might as well run unconditionally.

However, if the script is made unconditional, I think it might be a good idea to replace the `|| :` that @prusnak suggested with a surrounding if statement, since `|| :` will silence all possible errors that `cp` might return, not just those related to the lack of files to copy, which may not be obvious to everyone, and could potentially lead to errors that are difficult to debug. The downside to using an if statement is that the condition is harder to read and increases complexity.

```suggestion
  postInstall = ''
    # copy libggml_*.so and runners into lib
    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
    if [ $(ls -1 dist/*/lib/ | wc -l) != 0 ]; then
      mkdir -p $out/lib
      cp -r dist/*/lib/* $out/lib/
    fi
  '';
```
