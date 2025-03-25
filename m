From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:56:59 +0000
Message-ID: <392837.rc2012758874@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012743099@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012743099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012758874
X-GitHub-Login: HeitorAugustoLN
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

No, it doesn't disable XWayland support. It's already handled below by adding it to the system packages when `xwayland.enable` is set to `true`.
