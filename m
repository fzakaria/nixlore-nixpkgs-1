From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch: fix and enable strictDeps build
Date: Mon, 06 Oct 2025 11:16:37 +0000
Message-ID: <412487.rc2405763318@nixpkgs.nixlore.dev>
In-Reply-To: <412487.rc2118166154@nixpkgs.nixlore.dev>
References: <412487@nixpkgs.nixlore.dev> <412487.rc2118166154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412487#discussion_r2405763318
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
> @@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-KmuJruzQRFunhwUGz3bHhXgtD2m4+5Vk0n7xhzVBMWs=";
>    };
>  
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    SDL2

Using `sdl2-config` of the build platform is error-prone, since it provides the location of the build platform libraries, not the cross libraries.
For example
```
$ sdl2-config --libs
-L/nix/store/abm8r4b23958zn5l0isnqb0xy1z20q8y-sdl2-compat-2.32.56/lib -lSDL2
```
