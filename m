From: "HaDeSMonsta" <HaDeSMonsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 09:26:32 +0000
Message-ID: <359533.c2750625046@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2750625046
X-GitHub-Login: HaDeSMonsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I modified my Nixos config with the following stuff and this works as a workaround (for Plasma) :
> 
> system.activationScripts.xdg-portals.text = ''
>       #!/usr/bin/env bash
>       set -eu
> 
>       echo "Setting up xdg-desktop-portal-kde and xdg-desktop-portal for zoom-us"
> 
>       rm -f /usr/share/xdg-desktop-portal/portals
>       ln -s  /run/current-system/sw/share/xdg-desktop-portal/portals /usr/share/xdg-desktop-portal/portals
> 
>       mkdir -p /usr/libexec
>       rm -f /usr/libexec/xdg-desktop-portal-kde /usr/libexec/xdg-desktop-portal
>       ln -s  ${pkgs.kdePackages.xdg-desktop-portal-kde}/libexec/xdg-desktop-portal-kde /usr/libexec/xdg-desktop-portal-kde
>       ln -s  ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal /usr/libexec/xdg-desktop-portal
>     '';

I'd like to add one more thing, as this script first failed for me. Add `mkdir -p /usr/share/xdg-desktop-portal`. Without that line, the symlink could not be created.
Although even with that script, I can only screen share exactly once and after that, every screen/window I share is black, until I restart Zoom.

```nix
  system.activationScripts.xdg-portals.text = ''
    #!/usr/bin/env bash
    set -eu

    echo "Setting up xdg-desktop-portal-kde and xdg-desktop-portal for zoom-us"

    mkdir -p /usr/share/xdg-desktop-portal
    rm -f /usr/share/xdg-desktop-portal/portals
    ln -s  /run/current-system/sw/share/xdg-desktop-portal/portals /usr/share/xdg-desktop-portal/portals

    mkdir -p /usr/libexec
    rm -f /usr/libexec/xdg-desktop-portal-hyprland /usr/libexec/xdg-desktop-portal-gtk /usr/libexec/xdg-desktop-portal
    ln -s  ${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland /usr/libexec/xdg-desktop-portal-hyprland
    ln -s  ${pkgs.xdg-desktop-portal-gtk}/libexec/xdg-desktop-portal-gtk /usr/libexec/xdg-desktop-portal-gtk
    ln -s  ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal /usr/libexec/xdg-desktop-portal
    '';
```
