From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 11:41:00 +0000
Message-ID: <391600.rc2207253491@nixpkgs.nixlore.dev>
In-Reply-To: <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207253491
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

Why did you remove this? Was it unnecessary/incorrect?
