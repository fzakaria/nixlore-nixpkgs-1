From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 25 Mar 2025 01:06:45 +0000
Message-ID: <359533.c2749775892@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2749775892
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I dug into this issue as I couldn't get Zoom to work successfully under Wayland. This turned out to be a huge rabbit hole... I learned the following things about Zoom 6.3:
> > 
> > * Zoom looks for the portal configs at `/usr/share/xdg-desktop-portal/portals/` which are found in `/run/current-system/sw/share/xdg-desktop-portal/portals`. This could be fixed by a symlink leading Zoom to find the portal configs successfully as seen in the logs after doing so.
> > * Zoom looks for the executables related to the desktop portals at `/usr/lib{,64,exec}/xdg-desktop-portal-wlr` for example. Those are linked nowhere by default but contained in e.g. `${pkgs.xdg-desktop-portal-wlr.out}/libexec`. Those could in theory also be symlinked into the expected place but this is all the wrong approach for NixOS.
> > * Those hardcoded paths come from god knows where but the QT libraries shipped with Zoom at least contain hardcoded references to `/usr/` and `/usr/share` so they are a suspect. I wasn't able to find where the concrete reference to e.g. `xdg-desktop-portal-wlr` is specified and used.
> > 
> > I guess wrapping in a FHS env is probably the way to move forward with this.
> 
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

I've been trying to find time to try fhs-env with Zoom for ages;  I have used it before successfully, but it has occasionally been finicky to set up smoothly.
The above testing really does make it seem like this is the definitive fix — at least for this version of Zoom  😉
