From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: patch sdl-config to use setup-hook
Date: Mon, 10 Mar 2025 15:41:40 +0000
Message-ID: <387357.rc1987558013@nixpkgs.nixlore.dev>
In-Reply-To: <387357.patch.35065f107014@nixpkgs.nixlore.dev>
References: <387357@nixpkgs.nixlore.dev> <387357.patch.35065f107014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387357#discussion_r1987558013
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/lib/pkgconfig/sdl12_compat.pc $out/lib/pkgconfig/sdl.pc
>    '';
>  
> +  patches = [ ./find-headers.patch ];

```suggestion
  # search include paths of SDL_compat to enable usage as drop-in replacement for SDL
  patches = [ ./find-headers.patch ];
```
A comment would be nice explaining why this is needed
