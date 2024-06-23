From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: 1.8.9-2-20230920 -> 1.8.9-3-20240619
Date: Sun, 23 Jun 2024 12:20:07 +0000
Message-ID: <262323.rc1650063031@nixpkgs.nixlore.dev>
In-Reply-To: <262323.rc1649878986@nixpkgs.nixlore.dev>
References: <262323@nixpkgs.nixlore.dev> <262323.rc1649878986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262323#discussion_r1650063031
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -128,7 +185,7 @@ stdenv.mkDerivation rec {
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
>      maintainers = [ maintainers.sheepforce ];
> -    hydraPlatforms = [];
> +    hydraPlatforms = [ ];

Has been added some time ago by someone to avoid Hydra attempts of building this package and subsequently fail. This is what `lib.meta.dontDistribute` does and is correct for this package.
https://github.com/NixOS/nixpkgs/blob/938aa157bbd6e3c6fd7dcb77998b1f92c2ad1631/lib/meta.nix#L26
