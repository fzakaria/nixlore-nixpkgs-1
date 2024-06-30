From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sun, 30 Jun 2024 10:53:41 +0000
Message-ID: <323249.rc1660153598@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660153598
X-GitHub-Login: mrdev023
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

I don't know if yesterday i'll try to use chat to check the speed.

And i don't know if is a configuration regression or ollama regression because ollama ps display it use GPU at 100% but it's wrong
