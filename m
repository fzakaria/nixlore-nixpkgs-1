From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 14:23:59 +0000
Message-ID: <277221.rc1440510550@nixpkgs.nixlore.dev>
In-Reply-To: <277221.patch.daa53d291f10@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.patch.daa53d291f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1440510550
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -66,16 +64,17 @@ in
>      };
>  
>      agent.pinentryFlavor = mkOption {
> -      type = types.nullOr (types.enum pkgs.pinentry.flavors);
> +      # keep in sync with all possible favlors of pinentry
> +      type = types.nullOr (types.enum [ "curses" "tty" "emacs" "gtk2" "gnome3" "qt" ]);

If we're changing this type, why not also allow packages ([similar to home-manager's `rbw` module](https://github.com/nix-community/home-manager/blob/4d8f90205c6c90be2e81d94d0e5eedf71c1ba34e/modules/programs/rbw.nix#L44)).

This would allow using other `pinentry` implementations, like [`pinentry-rofi`](https://github.com/plattfot/pinentry-rofi).
