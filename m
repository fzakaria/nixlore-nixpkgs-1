From: "paradx" <paradx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't find xdg-desktop-portal
Date: Tue, 11 Mar 2025 08:57:15 +0000
Message-ID: <359533.c2713214587@nixpkgs.nixlore.dev>
In-Reply-To: <359533@nixpkgs.nixlore.dev>
References: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533#issuecomment-2713214587
X-GitHub-Login: paradx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It works for me after properly configuring xdg-desktop-portals, specifically wlr when running sway. You can find my configuration here: https://github.com/bobvanderlinden/nixos-config/blob/12dc52d0e286c932a1f3e02bccb2bb457e5dd9c0/system/modules/suites/sway.nix#L42-L108
> > This is using the zoom-us version from nixos-24.11.
> > I think for hyprland you'd need something like:
> > xdg.portal = {
> >   extraPortals = [
> >     xdg-desktop-portal-hyprland
> >   ];
> >   config.hyprland = {
> >     "org.freedesktop.impl.portal.ScreenCast" = "hyprland";
> >   };
> >   
> > };
> >     
> >   
> > [...]
> 
> Ooh, that's very interesting! I have to admit, I'm very unaware of the inner intracacies of XDG desktop portals, so this is useful detail. Any pointers about where you found these deeper details, [@bobvanderlinden](https://github.com/bobvanderlinden) ?

This solution sadly stopped working for me, since zoom 6.1.0 or higher is now required to join and host meetings. 
If there is any other idea how fix sceen sharing I gladly take any ideas. 

Changing the whole environment to use lightdm as suggested in the [zoom-forum](https://community.zoom.com/t5/Zoom-Meetings/share-screen-linux-wayland-broken/m-p/217528) is not really an option for me and would probably not work on nix anyways.
