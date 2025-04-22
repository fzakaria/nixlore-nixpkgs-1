From: "kosail" <kosail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Tue, 22 Apr 2025 01:42:00 +0000
Message-ID: <390251.c2819842296@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-2819842296
X-GitHub-Login: kosail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, buddies! I found a way of changing the theme variations of `sddm-astronaut`.
After taking a look into the variation .nix file on github ([link here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/data/themes/sddm-astronaut/default.nix)) I got two things clear (correct me if I'm wrong. Again, I'm a noob into this of nix):

1. The package exposes two parameters:
- `embeddedTheme`: Changes the default theme variant
- `themeConfig`: Allows customizing theme settings

2.  The `installPhase` already contains logic to:
- Replace the `ConfigFile` line in `metadata.desktop`
- Handle custom theme configurations

In summary, **the package is specifically designed to accept theme configuration through its derivation parameters.** 
You can just do something like this in your configuration.nix file:
```
let
  customized_sddm_astronaut = pkgs.sddm-astronaut.override {
    embeddedTheme = "hyprland_kath"; # The name of the theme you most loved
    themeConfig = {
      Background = "path/to/background.jpg"; # This theme also accepts videos
    };
  };
in {
# your config here...

  services.displayManager.sddm = {
    enable = true;
    extraPackages = with pkgs; [
      customized_sddm_astronaut # change the name of the package here to the one you created
     ];

    theme = "sddm-astronaut-theme"; # This remains the same because is the name of the theme, not the package
    settings = {
      Theme = {
        Current = "sddm-astronaut-theme"; # Remains the same
      };
    };
  };
```

Last but not least. I previously said:

> Make sure to have both `sddm-astronaut` and `kdePackages.qtmultimedia` to your `environment.systemPackages` or users packages.

Well, now replace `sddm-astronaut` with `customized_sddm_astronaut` or the name you set for the package.

This may be too messy, but I hope is useful for beginners since NixOS wiki is... well... not as resourceful as Arch Wiki.
See you later, cheers!
