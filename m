From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 15:53:53 +0000
Message-ID: <392837.rc2020189258@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2020162171@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2020162171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020189258
X-GitHub-Login: thefossguy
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

In this context, the "core" packages refer to packages necessary for the _vanilla_ experience for a new user.
