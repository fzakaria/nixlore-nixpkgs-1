From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Tue, 15 Jul 2025 12:58:06 +0000
Message-ID: <391600.rc2207408560@nixpkgs.nixlore.dev>
In-Reply-To: <391600.rc2207253491@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.rc2207253491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2207408560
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

i believe it should as long as it signals its closure to `logind` for the people who aren't using a display manager (however, for the people who are using a display manager, this should be handled automatically)

if we want more control, we could use `BindsTo` - where it will be a direct dependency of graphical session so it will always stop when graphical session stops

i think we should be good using `wantedBy` but just so it doesn't break for the people who are currently using this, I'll go ahead and test if this works with or without a display manager and play with `BindsTo` as well

i'll let you know when i test this out and after that we can go ahead and discuss about merging this
