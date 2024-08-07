From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 15:07:05 +0000
Message-ID: <332983.rc1707215107@nixpkgs.nixlore.dev>
In-Reply-To: <332983.patch.c5a289bc24e4@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev> <332983.patch.c5a289bc24e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#discussion_r1707215107
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ];
>          part2 = builtins.attrNames wrapperDataSubstitutions;
>        };
> -    in
> +    in lib.optionalString stdenv.isLinux

I'd prefer to only condition the substitution and not all of the postInstall... We might enable multiple outputs in the future for other platforms, and you'd still want to delete all `*.la` files...
