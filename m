From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_classic: 2.32.2 -> 2.32.4
Date: Thu, 17 Apr 2025 11:52:04 +0000
Message-ID: <398067.rc2048786551@nixpkgs.nixlore.dev>
In-Reply-To: <398067.patch.35eaead711c5@nixpkgs.nixlore.dev>
References: <398067@nixpkgs.nixlore.dev> <398067.patch.35eaead711c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398067#discussion_r2048786551
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
> @@ -86,19 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    outputBin = "dev"; # sdl-config
>  
> -  patches = [
> -    # `sdl2-config --cflags` from Nixpkgs returns include path to just SDL2.
> -    # On a normal distro this is enough for includes from all SDL2* packages to work,
> -    # but on NixOS they're spread across different paths.
> -    # This patch + the setup-hook will ensure that `sdl2-config --cflags` works correctly.
> -    ./find-headers.patch

you probably only intended to drop the commit that is now included in the release, not the header patch? Otherwise, please also remove the header patch file.
