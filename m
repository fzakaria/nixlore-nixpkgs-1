From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Thu, 01 May 2025 13:16:16 +0000
Message-ID: <401159.rc2070257548@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2067414030@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2067414030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2070257548
X-GitHub-Login: ahoneybun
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

If we have a general list that will start a session and keep it stable I think that is good. It would give folks moving from Sway or Hyprland a place to start if they want to continue using 3rd party Wayland tools.
