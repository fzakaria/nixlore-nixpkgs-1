From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-desktop/gdm?: Screen Lock requires GDM
Date: Wed, 11 Jun 2025 13:35:10 +0000
Message-ID: <415677.c2962741756@nixpkgs.nixlore.dev>
In-Reply-To: <415677@nixpkgs.nixlore.dev>
References: <415677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415677#issuecomment-2962741756
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Or do I need to add in `displayManager.gdm.enable` now, did something change with Gnome that I am missing in my config?  

> clan branch. You misunderstood. I just wanted to say that gdm.enable is false and you need to enable it

Is it though?  To me it appears enabled:
```
{ config, pkgs, ... }:

{  
  services.desktopManager.gnome.enable = true;
  security.pam.services.gdm.enableGnomeKeyring = true;
}
```
[link](https://git.disroot.org/Zonsopkomst/flake/src/commit/8cca813c6fbfba94c28102152be65c3738a8852b/display/gdm.nix#)

I don't see anything else disabled that is gdm related: [search gdm](https://git.disroot.org/Zonsopkomst/flake/search/branch/clan?path=&q=gdm&mode=exact)

Thanks for the help.  If I'm still not following, I apologize.  It's easy to get in the weeds with Nix, but it's still the best.
