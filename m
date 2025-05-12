From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Mon, 12 May 2025 07:54:22 +0000
Message-ID: <401159.rc2084052827@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067414030@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2084052827
X-GitHub-Login: Pandapip1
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

I think you're currently thinking a use case exists where one currently does not. If/when a valid substitute for `cosmic-panel` exists, we can always make this not error.
