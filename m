From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex-Desktop: Clicking sign-in or sign-up does nothing.
Date: Mon, 16 Sep 2024 11:36:05 +0000
Message-ID: <341968.c2352671631@nixpkgs.nixlore.dev>
In-Reply-To: <341968@nixpkgs.nixlore.dev>
References: <341968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341968#issuecomment-2352671631
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick test seems to confirm that setting `xdg.portal.xdgOpenUsePortal` to `false` prevented plex from opening links (after a reboot). Switching back to true causes them to work again. Does using and enabling that setting have any effect for you?
> 
> Here's my full kde specific settings with working links, but xdgOpenUsePortal is mostly likely the setting you need.
> 
> ```
> { pkgs, ... }:
> {
>   services = {
>     displayManager.sddm.enable = true;
>     desktopManager.plasma6.enable = true;
>     xserver = {
>       enable = true;
>     };
> 
>   };
> 
>   xdg.portal.enable = true;
>   xdg.portal.xdgOpenUsePortal = true;
>   xdg.portal.extraPortals = [
>     pkgs.xdg-desktop-portal-kde
>     pkgs.xdg-desktop-portal-gtk
>   ];
> }
> ```

This certainly fixed it for me. Thank you for sharing that.
