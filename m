From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 18:20:12 +0000
Message-ID: <308395.rc2136234325@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132753119@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132753119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2136234325
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -202,15 +445,19 @@ let
> [...]
>          gpl1Plus
>        ];
> -      maintainers = [ ];
> +      maintainers = with lib.maintainers; [
> +        sodiboo
> +        Makuru
> +      ];
>        platforms = lib.platforms.linux; # TODO: ++ darwin;

source code. the Squirrel language does have a JIT compiler and from what i gather it supports an intermediate bytecode representation (like a jar file), but the game seems to expect *source code* in the paksets.

`fd '\.nut$' $(nix build --print-out-paths --no-link .#simutrans)`
