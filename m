From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 21:31:03 +0000
Message-ID: <323249.rc1659998732@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1659998732
X-GitHub-Login: abysssol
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

> Does `ollama` actually need `LD_LIBRARY_PATH`?

I don't really know. I normally would have tested that locally, but am unable to do so at the moment, so I was more cautious and decided to leave it in case it was necessary.

Since you seem to think it's unnecessary, I just pushed some code removing the wrapper. Hopefully rocm and cuda both still work right, though I will need others to test both to see if they use the gpu.

@mrdev023 Could you test the new version to see if cuda still works right?
