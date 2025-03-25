From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:50:53 +0000
Message-ID: <392837.rc2012750628@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012743099@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012743099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012750628
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +      with pkgs;
> +      [
> +        adwaita-icon-theme
> +        alsa-utils
> +        cosmic-applets
> +        cosmic-applibrary
> +        cosmic-bg
> +        (cosmic-comp.override { useXWayland = cfg.xwayland.enable; })

Setting `useXWayland` to `false` means we're disabling XWayland support even if the user has set the option `services.desktopManager.cosmic.xwayland.enable` to `true`. I don't think that we should do this.
