From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: symlink package config specification file into sdl.pc
Date: Sat, 08 Mar 2025 21:54:57 +0000
Message-ID: <388304.rc1986162209@nixpkgs.nixlore.dev>
In-Reply-To: <388304.patch.aa8bb5399126@nixpkgs.nixlore.dev>
References: <388304@nixpkgs.nixlore.dev> <388304.patch.aa8bb5399126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388304#discussion_r1986162209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
> @@ -50,6 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    setupHook = ./setup-hook.sh;
>  
> +  postInstall = ''
> +    ln -s $out/lib/pkgconfig/sdl12_compat.pc $out/lib/pkgconfig/sdl.pc

```suggestion
    # allow as a drop in replacement for SDL
    ln -s $out/lib/pkgconfig/sdl12_compat.pc $out/lib/pkgconfig/sdl.pc
```
