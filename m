From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 12:02:06 +0000
Message-ID: <391600.rc2207293147@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2207259324@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2207259324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207293147
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -1,385 +1,49 @@
> [...]
> -          opacity = cfg.menuOpacity;
> -        };
> -      };
> -      defaultText = literalExpression ''
> +    settings = mkOption {
> +      type = formats.libconfig.type;
> +      default = { };
> +      description = "Picom configuration in libconfig format.";

you're right I shouldn't have changed it, i'll put it back :D
