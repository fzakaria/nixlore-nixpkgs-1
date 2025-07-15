From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 16:14:17 +0000
Message-ID: <391600.rc2207949977@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2207253491@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2207253491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207949977
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -1,385 +1,49 @@
> [...]
> +    environment.etc."xdg/picom/picom.conf".source =
> +      formats.libconfig.generate "picom.conf" cfg.settings;
>  
>      systemd.user.services.picom = {
> -      description = "Picom composite manager";
> +      description = "Picom Compositor";
>        wantedBy = [ "graphical-session.target" ];
> -      partOf = [ "graphical-session.target" ];

update on this, i kept having issues running the picom service with `BindsTo` and `wantedBy` options, it would be nicer to stick to `partOf` since it works everytime doesn't break anything
