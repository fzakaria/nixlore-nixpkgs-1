From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/simplesamlphp: init
Date: Sat, 11 May 2024 18:57:28 +0000
Message-ID: <305981.rc1597493312@nixpkgs.nixlore.dev>
In-Reply-To: <305981.rc1578361155@nixpkgs.nixlore.dev>
References: <305981@nixpkgs.nixlore.dev> <305981.rc1578361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305981#discussion_r1597493312
X-GitHub-Login: thenhnn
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

Probably no.
