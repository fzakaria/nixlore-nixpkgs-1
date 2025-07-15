From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 12:19:09 +0000
Message-ID: <391600.rc2207326715@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2207253491@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2207253491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207326715
X-GitHub-Login: rnhmjoj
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

With only `wantedBy`, will the service stop when the graphical session is closed?
