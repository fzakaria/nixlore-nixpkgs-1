From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 19:27:34 +0000
Message-ID: <392837.rc2012804924@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012743099@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012743099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012804924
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

Setting `useXWayland = false` in the cosmic-comp override doesn't disable XWayland support for the COSMIC desktop environment, but rather, it prevents PATH pollution by ensuring XWayland is provided through a single, explicit source in the system packages instead of being duplicated within the compositor package itself. When a user enables XWayland with `services.desktopManager.cosmic.xwayland.enable = true`, the module correctly adds the standalone `xwayland` package to the system packages list via `lib.optionals cfg.xwayland.enable [ xwayland ]`, providing XWayland through the system-wide PATH rather than redundantly including it in cosmic-comp's wrapped PATH environment.
