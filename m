From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sun, 30 Jun 2024 13:32:50 +0000
Message-ID: <323249.rc1660182253@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660182253
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -118,16 +118,12 @@ let
> [...]
> -    rocmPath
> -  ] ++ lib.optionals enableCuda [
> -    linuxPackages.nvidia_x11
> -  ];
> -  wrapperOptions = builtins.concatStringsSep " " ([
> -    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs}'"
> +  wrapperOptions = [
> +    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib'"

Ok, I created a reproducer: https://gist.github.com/SomeoneSerge/309d4e26fdf0af328968cfcfac33347e

Basically, `ollama serve` does successfully load `libcuda.so` using `DT_RUNPATH`: https://gist.github.com/SomeoneSerge/309d4e26fdf0af328968cfcfac33347e#file-run-ollama-log-L111

However, it also generates another executable on the fly (maybe during `ollama run`), and that executable is incorrect and fails to load `libcuda.so`:
```
        61:	 search path=/nix/store/hzh8w7jkkqf6wlngvy0rb26bxjzphcpz-cuda-toolkit/lib/glibc-hwcaps/x86-64-v3:...:/nix/store/avkdrmgnn4c0b4sqnlgbn0w464cavh33-cuda_cudart-12.2.140/lib
                		(RUNPATH from file /build/ollama1724294767/runners/cuda_v12/ollama_llama_server)
```
