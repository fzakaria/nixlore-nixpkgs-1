From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Mon, 01 Jul 2024 01:45:28 +0000
Message-ID: <323249.rc1660365390@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660365390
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

> If I can find the right place, what would I have to put there? Should I just use patchelf to add libcuda.so to the binary's runpath, or is there some way to use whatever autoAddDriverRunpath does on arbitrary binaries?

Something like `addDriverRunpath cuda_v12_runner.so` (warning: a purely made up name) after `go generate`

> This applies to https://github.com/NixOS/nixpkgs/issues/323672: "reus[ing] the prebuilt llama-cpp from Nixpkgs" isn't really possible because ollama doen't use stock llama-cpp in the first place

I think this might be feasible after all, but let's not get ahead of ourselves.


For now, let's just recover the `wrapProgram` logic and rely on `LD_LIBRARY_PATH` to handle the embedded runners
