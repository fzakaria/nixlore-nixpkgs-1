From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinball: 0.3.20201218 -> 0.3.20201218-unstable-2024-11-14
Date: Fri, 07 Feb 2025 09:48:42 +0000
Message-ID: <379704.rc1946258096@nixpkgs.nixlore.dev>
In-Reply-To: <379704.rc1945456705@nixpkgs.nixlore.dev>
References: <379704@nixpkgs.nixlore.dev> <379704.rc1945456705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379704#discussion_r1946258096
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinball/package.nix b/pkgs/by-name/pi/pinball/package.nix
> @@ -30,26 +33,23 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [
>      libglvnd
> -    SDL
> -    SDL_image
> -    SDL_mixer
> +    libtool

It needs it at runtime (for libltdl), i.e. as a build input, not a native build input.
