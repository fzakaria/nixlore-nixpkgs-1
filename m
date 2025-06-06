From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Fri, 06 Jun 2025 22:22:07 +0000
Message-ID: <308395.rc2132970472@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132757660@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132757660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2132970472
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> -      passthru.meta = binaries.meta // {
> +      strip = false;
> +      passthru.meta = simutrans-bin.meta // {
>          hydraPlatforms = [ ];
>        };
> -      passthru.binaries = binaries;
> +      passthru.bin = simutrans-bin;
> +      passthru.pakSpec = pakSpec;

> I am a bit confused by having bin and binaries here. They seem duplicated.

I tried to rename `simurans_binaries` -> `simutrans-bin`, under the impression that a `-bin` suffix is more conventional in nixpkgs ([this is the only one with a `_binaries` suffix](https://search.nixos.org/packages?channel=25.05&query=_binaries) vs [200-something with `-bin`](https://search.nixos.org/packages?channel=25.05&query=-bin)). I think i fucked up if both are visible in the end result.

> Also placing meta in passthru is a bit unusual. I would expect it on the same level as passthru

Yeah, idk, [it was like that before i touched it](https://github.com/NixOS/nixpkgs/blob/4792576cb003c994bd7cc1edada3129def20b27d/pkgs/by-name/si/simutrans/package.nix#L129-L131) and i never questioned it. I'll change this.
