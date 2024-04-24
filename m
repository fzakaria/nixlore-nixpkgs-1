From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 19:32:00 +0000
Message-ID: <305981.rc1578415136@nixpkgs.nixlore.dev>
In-Reply-To: <305981.rc1578370383@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.rc1578370383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578415136
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
> [...]
> +                ]
> +                + ", "
> +                + lib.pipe x [
> +                  (lib.filterAttrs (k: v: k != ""))
> +                  (lib.mapAttrsToList (k: v: "${phpLib.buildPhpExpression k} => ${phpLib.buildPhpExpression v}"))
> +                  (lib.concatStringsSep ", ")
> +                ]
> +                + ")"

PHP array can be both ordinary list **and** key-value map, as [described in PHP docs](https://www.php.net/manual/en/language.types.array.php). I should probably split this into functions, to make this more readable.
