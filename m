From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Sun, 21 Jul 2024 17:34:57 +0000
Message-ID: <308475.rc1685783129@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1685783129
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/xkb.nix b/nixos/modules/services/desktops/xkb.nix
> @@ -0,0 +1,68 @@
> [...]
> +    };
> +
> +    dir = lib.mkOption {
> +      type = lib.types.path;
> +      default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
> +      defaultText = lib.literalExpression ''"''${pkgs.xkeyboard_config}/etc/X11/xkb"'';
> +      description = ''
> +        Path used for -xkbdir xserver parameter.

Not sure if this makes sense outside of X context.
