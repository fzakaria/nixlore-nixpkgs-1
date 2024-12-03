From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Tue, 03 Dec 2024 12:41:34 +0000
Message-ID: <335647.rc1867657653@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.6f58cc224f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1867657653
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -209,21 +207,21 @@ in
> [...]
> -              type = with types; nullOr (listOf str);
> +            args = lib.mkOption {
> +              type = with lib.types; nullOr (listOf str);
>                default = null;
>                description = ''
>                  Arguments that must be provided to the command. When set to
> -                `[]`, the command must be run without any arguments.
> +                `[]`, the command must be run without lib.any arguments.

revert
