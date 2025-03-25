From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 07:47:47 +0000
Message-ID: <359533.c2750372974@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2750372974
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Unfortunately, I don't know enough about fhs-env to make the runScript.
> 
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

Great, thanks! This worked for me on sway, just replacing kde with wlr and gtk. (Not sure I needed the latter.)
