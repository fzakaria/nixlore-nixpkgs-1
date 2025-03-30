From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 15:46:47 +0000
Message-ID: <392837.rc2020188047@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2020162171@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2020162171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020188047
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,169 @@
> [...]
> +      ]
> +      ++ lib.optionals cfg.xwayland.enable [
> +        xwayland
> +      ]
> +      ++ lib.optionals config.services.flatpak.enable [
> +        cosmic-store
> +      ]
> +    ) config.environment.cosmic.excludePackages;

COSMIC is extremely modular by design, so there is no "core" packages that are strictly needed, `cosmic-comp` can be replaced with other compositors such as niri, `cosmic-session` can be replaced with [alternative sessions](https://github.com/Drakulix/cosmic-ext-extra-sessions), so I think it is fine as is. The only packages that might be required to make COSMIC look like COSMIC is `cosmic-panel`, but it isn't required to the point you can't launch COSMIC without it.
