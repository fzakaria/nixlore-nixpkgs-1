From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 14 May 2025 05:26:55 +0000
Message-ID: <401159.rc2088065975@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067414030@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2088065975
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -32,45 +67,32 @@ in
> [...]
> +          xdg-user-dirs
> +        ]
> +        ++ lib.optionals config.services.flatpak.enable [
> +          # User may have Flatpaks enabled but might not want the `cosmic-store` package.
> +          cosmic-store
> +        ]
> +      )
> +    ) config.environment.cosmic.excludePackages;

Can we have a vote on this? :+1: for keeping it as warning and :-1: as turning it into an error.
Edit: React to this message for your vote.
