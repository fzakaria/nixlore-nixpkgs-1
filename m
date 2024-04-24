From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 18:56:04 +0000
Message-ID: <305981.rc1578370383@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578370383
X-GitHub-Login: infinisil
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

I'm also not sure what this is meant to be. It seems to render both an attribute set and a list. This definitely needs to either be rethought or explained better.
