From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Fri, 30 May 2025 13:33:44 +0000
Message-ID: <401159.rc2115941203@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067414030@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2115941203
X-GitHub-Login: alyssais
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

A warning is fine, but in that case there needs to be an option to disable the warning. We should never get into the situation where users are expecting there to always be a warning when they evaluate their configuration — there needs to be a way to fix the warning.  Otherwise we cause alarm fatigue.
