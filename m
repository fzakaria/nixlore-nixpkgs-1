From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Sat, 08 Feb 2025 14:56:44 +0000
Message-ID: <352193.rc1947839571@nixpkgs.nixlore.dev>
In-Reply-To: <352193.rc1822154839@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev> <352193.rc1822154839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#discussion_r1947839571
X-GitHub-Login: istudyatuni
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

Why remove wlr?
