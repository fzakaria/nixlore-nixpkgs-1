From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: workaround idle inhibit not working in Firefox
Date: Wed, 23 Oct 2024 14:34:30 +0000
Message-ID: <348792.rc1812917847@nixpkgs.nixlore.dev>
In-Reply-To: <348792.rc1812711928@nixpkgs.nixlore.dev>
References: <348792@nixpkgs.nixlore.dev> <348792.rc1812711928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348792#discussion_r1812917847
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
> @@ -144,7 +144,19 @@ in
>        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
>  
>        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
> -      xdg.portal.config.sway.default = lib.mkDefault [ "wlr" "gtk" ];
> +      # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
> +      # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
> +      xdg.portal.config.sway = lib.mkDefault {

The way I understand `lib.mkDefault`, any change to `xdg.portal.config.sway` would change the whole set. I might be wrong though.
