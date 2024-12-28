From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mupen64plus: add patches for GCC14
Date: Sat, 28 Dec 2024 12:00:44 +0000
Message-ID: <368796.rc1898897240@nixpkgs.nixlore.dev>
In-Reply-To: <368796.patch.c4c879450840@nixpkgs.nixlore.dev>
References: <368796@nixpkgs.nixlore.dev> <368796.patch.c4c879450840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368796#discussion_r1898897240
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/mupen64plus.nix b/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
> @@ -20,6 +21,26 @@ mkLibretroCore {
> [...]
>    };
>  
> +  # Fix for GCC 14
> +  # https://github.com/libretro/mupen64plus-libretro-nx/pull/526
> +  patches = [
> +    (fetchpatch2 {
> +      name = "minizip-avoid_trying_to_compile_problematic_code.patch";
> +      url = "https://github.com/libretro/mupen64plus-libretro-nx/commit/2b05477dd9cd99e7f9425f58cb544f454fc0d813.patch";

fetchpatch2 needs to add `?full_index=1` to the end of the url: https://github.com/NixOS/nixpkgs/issues/257446
```suggestion
      url = "https://github.com/libretro/mupen64plus-libretro-nx/commit/2b05477dd9cd99e7f9425f58cb544f454fc0d813.patch?full_index=1";
```
