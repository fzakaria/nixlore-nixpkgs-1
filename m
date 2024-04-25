From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: 1.62.3 -> 1.62.3-unstable-2024-04-22
Date: Thu, 25 Apr 2024 10:48:16 +0000
Message-ID: <306652.rc1579268547@nixpkgs.nixlore.dev>
In-Reply-To: <306652.rc1579262383@nixpkgs.nixlore.dev>
References: <306652@nixpkgs.nixlore.dev> <306652.rc1579262383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306652#discussion_r1579268547
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
> @@ -116,13 +116,15 @@ stdenv.mkDerivation rec {
> [...]
>        '';
> -
> -      license = licenses.unfreeRedistributable // {
> -        url = "https://github.com/snes9xgit/snes9x/blob/${version}/LICENSE";
> +      license = lib.licenses.unfreeRedistributable // {
> +        url = "https://github.com/snes9xgit/snes9x/blob/${finalAttrs.src.rev}/LICENSE";
>        };
> -      maintainers = with maintainers; [ qknight thiagokokada ];

_D'oh_! It was a mistake.

I was looking at the [soft retirements issue](https://github.com/NixOS/nixpkgs/issues/290642) while editing other PRs.
