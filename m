From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 12:02:17 +0000
Message-ID: <323249.rc1659792351@nixpkgs.nixlore.dev>
In-Reply-To: <323249.patch.9f910d23b452@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.patch.9f910d23b452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1659792351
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

1. `/run/opengl-driver/lib` should be `${addDriverRunpath.driverLink}/lib` to simplify future migrations
1. Does `ollama` actually need `LD_LIBRARY_PATH`? I see it's a native program, is it not enough tthat `addDriverRunpath` patches dt `DT_RUNPATH`s?
