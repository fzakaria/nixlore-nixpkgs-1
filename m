From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Sun, 13 Jul 2025 06:38:35 +0000
Message-ID: <391600.rc2203177900@nixpkgs.nixlore.dev>
In-Reply-To: <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2203177900
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -24,30 +24,32 @@ let
> [...]
> +        sep = if (top && isAttrs v) then ": " else " = ";
>        in
> -      "${escape [ sep ] k}${sep}${mkValueString v};"
> +      "${escape [ sep ] k}${sep}${mkValueString toList v};"
>      );
>  
>    # This serializes a Nix expression to the libconfig format.
>    mkValueString =

A libconfig generator has been added to Nixpkgs somewhat recently. This should all be replaced with `pkgs.formats.libconfig`.
