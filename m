From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 15:32:34 +0000
Message-ID: <348193.rc1798411519@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798411519
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +  options.programs.niri = {
> +    enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
> +
> +    package = lib.mkPackageOption pkgs "niri" { };
> +
> +    # Recommended by upstream
> +    # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> +    portalPackage = lib.mkPackageOption pkgs "xdg-desktop-portal-gnome" { };

Should this really be configurable? This isn't a recommendation upstream, it's a requirement. Most notably, [niri implements the GNOME screencast interface](https://github.com/YaLTeR/niri/blob/d7156df8428cb9e6665a212e66c74bdb25842be8/src/dbus/mutter_screen_cast.rs#L104), but [this isn't the only such case where niri implements a GNOME interface](https://github.com/search?q=repo%3AYaLTeR%2Fniri+%2Forg%5B%5C.%5C%2F%5Dgnome%2F&type=code). It doesn't make any sense to set this `portalPackage` to just about any other value.

[Searching for `portalPackage` in NixOS options](https://search.nixos.org/options?channel=unstable&type=packages&query=portalPackage) yields that this option only exists otherwise for Hyprland, which makes sense, as they *do* make an in-house xdg-desktop-portal that one would reasonably want to override at the same time as the actual hyprland package, and i'd assume even necessary because it might not be compatible with several Hyprland versions?
