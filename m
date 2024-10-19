From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sat, 19 Oct 2024 21:56:52 +0000
Message-ID: <348193.rc1807487349@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807021012@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807021012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807487349
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,90 @@
> [...]
> +    };
> +
> +    # Recommended by upstream
> +    # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +    portalPackage = lib.mkPackageOption pkgs "xdg-desktop-portal-gnome" {
> +      # https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798515394
> +      extraDescription = "Note: `xdg-desktop-portal-gnome` is required for screencast support";
> +    };

> it may still be nice to have at the user's choice for things like the file chooser

this should be done by adding the other portal in question, and setting `xdg.portal.config.niri."
org.freedesktop.impl.portal.FileChooser" = [ "lxqt" ];`.

changing the portal in this option will just break screencast functionality. you don't need to swap out the whole portal if you prefer one file chooser over another, they can coexist.

> This also allows for easily using a modified version of `xdg-deskop-portal-gnome`

fair enough, but given that [even the *gnome module* doesn't include this option](https://github.com/NixOS/nixpkgs/blob/4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0/nixos/modules/services/x11/desktop-managers/gnome.nix#L283), i don't see it being used by any niri user, ever. and if a user wants to change the gnome portal, they can always use an overlay to do so. (and if they're enabling the niri and gnome environments at the same time, they probably *should* use an overlay to do so, else they'll have two distinct `xdg-desktop-portal-gnome` installed, and that probably doesn't work out too well, if the system even builds at all)
