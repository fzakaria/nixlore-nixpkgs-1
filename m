From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 18:47:41 +0000
Message-ID: <305981.rc1578361155@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578361155
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
> [...]
> +                (map phpLib.buildPhpExpression)
> +                (lib.concatStringsSep ", ")
> +              ]
> +              + ")"
> +            else if type == "set"
> +            then
> +              if builtins.hasAttr "_secret" x
> +              then "eval(file_get_contents(\"${x._secret}\"))"

This kind of looks like functionality from https://github.com/NixOS/nixpkgs/pull/179471. It would be great to solve this generally with such a PR, but I'm not really opposed to having a PHP-specific solution here.

In any case, please use a similar approach as the other formats here, e.g. see `pkgs.formats.elixir`. And this definitely needs to be documented and tested properly.
