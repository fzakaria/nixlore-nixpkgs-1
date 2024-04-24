From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Wed, 24 Apr 2024 18:54:23 +0000
Message-ID: <305981.rc1578368513@nixpkgs.nixlore.dev>
In-Reply-To: <305981.r2020661705@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.r2020661705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1578368513
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,85 @@ rec {
> [...]
> +                (lib.concatStringsSep ", ")
> +              ]
> +              + ")"
> +            else if type == "set"
> +            then
> +              if builtins.hasAttr "_secret" x
> +              then "eval(file_get_contents(\"${x._secret}\"))"
> +              else if builtins.hasAttr "" x && builtins.typeOf x."" == "list"

Same here, don't use the empty `""` attribute, but rather something more descriptive (even if it's meant to be internal). Also just in general you can use `x ? ""` instead of `builtins.hasAttrs`.
