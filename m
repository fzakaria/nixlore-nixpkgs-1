From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 16:31:52 +0000
Message-ID: <391600.rc2207984593@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2203177900@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2203177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207984593
X-GitHub-Login: 2hexed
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

> Why did you remove all the options under `services.picom`? If you really want to, you could move them under `services.picom.settings` with the original names and keep the documentation/type checking, but removing the entirely is a net negative in term of usability.

i added back pls review and let me know :))
