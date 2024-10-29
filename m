From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Tue, 29 Oct 2024 21:57:07 +0000
Message-ID: <352193.rc1821580302@nixpkgs.nixlore.dev>
In-Reply-To: <352193.patch.0089fb212c40@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev> <352193.patch.0089fb212c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#discussion_r1821580302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -147,9 +147,8 @@ in
>        # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
>        # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
>        xdg.portal.config.sway = {
> -        # Use xdg-desktop-portal-gtk for every portal interface...
> -        default = "gtk";
> -        # ... except for the ScreenCast, Screenshot and Secret
> +        default = lib.mkDefault [ "wlr" "gtk" ];

Do we want to use mkDefault here? If people specify a value, then the list of wlr and gtk is dropped instead of added.
