From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: refactor to work with x11 and wayland sessions
Date: Sat, 25 Jan 2025 15:56:34 +0000
Message-ID: <354883.rc1929567422@nixpkgs.nixlore.dev>
In-Reply-To: <354883.patch.df725929dbf3@nixpkgs.nixlore.dev>
References: <354883@nixpkgs.nixlore.dev> <354883.patch.df725929dbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354883#discussion_r1929567422
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
> @@ -15,25 +14,43 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
>  
> -    services.xserver.desktopManager.session = singleton {
> +    services.xserver.desktopManager.session =
> +      let lxqtSession = if cfg.enableWaylandSession
> +                        then "${pkgs.lxqt.lxqt-wayland-session}/bin/startlxqtwayland"
> +                        else "${pkgs.lxqt.lxqt-session}/bin/startlxqt";

Hmmm I would expect the two sessions co-installable and wayland session actually comes from `/share/wayland-sessions` (if you use `services.xserver.desktopManager.session` it will always be placed in `/share/xsessions`), did you try `services.displayManager.sessionPackages` for wayland session?

Edit: Later I noticed the `export XDG_CONFIG_DIRS=$XDG_CONFIG_DIRS''${XDG_CONFIG_DIRS:+:}${config.system.path}/share` thing, if this is also needed in wayland session, I guess this can either implemented in a wrapper script or just  `environment.extraInit` :joy:
