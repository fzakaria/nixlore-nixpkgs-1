From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Tue, 29 Apr 2025 20:52:27 +0000
Message-ID: <401159.rc2067414030@nixpkgs.nixlore.dev>
In-Reply-To: <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.patch.38edd1aa6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2067414030
X-GitHub-Login: HeitorAugustoLN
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

Instead of adding a warning in case a required package gets removed, we should just not allow them to be removed. Makes the implementation simpler and cleaner, just like it is done in other desktop environment modules such as [Plasma 6](https://github.com/NixOS/nixpkgs/blob/a776364d6758396a3704071cc9f5625ad997eed3/nixos/modules/services/desktop-managers/plasma6.nix#L182-L184)

```suggestion
    environment.systemPackages =
    let
      # corePackages or requiredPackages moved in here
      optionalPackages = with pkgs; [
          adwaita-icon-theme
          alsa-utils
          cosmic-applets
          cosmic-edit
          cosmic-icons
          cosmic-player
          cosmic-randr
          cosmic-settings
          cosmic-screenshot
          cosmic-term
          cosmic-wallpapers
          hicolor-icon-theme
          playerctl
          pop-icon-theme
          pop-launcher
          xdg-user-dirs
      ]
      ++ lib.optional config.services.flatpak.enable cosmic-store;
    in
    corePackages
    ++ utils.removePackagesByName optionalPackages config.environment.cosmic.excludePackages
    ++ lib.optional cfg.xwayland.enable xwayland;
```
