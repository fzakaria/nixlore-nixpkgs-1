From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Sun, 20 Apr 2025 08:04:35 +0000
Message-ID: <399840.rc2051663310@nixpkgs.nixlore.dev>
In-Reply-To: <399840.patch.a8358f64e168@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev> <399840.patch.a8358f64e168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#discussion_r2051663310
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
> @@ -38,6 +38,13 @@ in
> [...]
>        };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.emacs;
> +        defaultText = literalExpression "pkgs.emacs";
> +        description = "Which Emacs package to use for EXWM.";
> +        example = literalExpression "pkgs.emacs-gtk";
> +      };

This can be simplified by using [`lib.mkPackageOption`](https://noogle.dev/f/lib/mkPackageOption).
