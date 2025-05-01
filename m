From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Thu, 01 May 2025 18:26:14 +0000
Message-ID: <403064.c2845430535@nixpkgs.nixlore.dev>
In-Reply-To: <403064@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#issuecomment-2845430535
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  maybe it would be better to write a NixOS module for Zoom. That way, the sum total of the configuration could be taken into effect.

I added another commit which follows that way ... a bit.  I don't know much about hyperland or xdg-desktop-portals in general, but from looking at the `config/xdg/portal.nix` module, I grew the impression that using the `extraPortals` list seems a good idea.  That option's description even promises that GNOME and KDE add their respective portal implementations automatically; so with my second commit, they should also become a dependency of the zoom package.

I also added a commit with a very simple vm test that checks the module actually works.

Deal @philiptaron , please consider these commits as draft.  I'm not an xdg-desktop-portal user and I might totally misunserstand the `config/xdg/portal.nix` module.  The third commit especially got only authored as it was the easiest way for me to check if the new module works in general.  Feel free to change those commits as far as Github permits to do so, and/or to merge only a subset of my branch, as you see fit.

> The best option would be one where the relevant tools are landed in the bwrap at _runtime_

I'm not sure if I understand that correctly.  Where should the package look for the relevant tools?  Maybe in `/run/current-system/sw/...`?  To be honest, my instincts tell me to avoid having a package looking for libraries outside its own closure -- in particluar as the unmodified zoom binary is doing exactly that (it looks in `/usr/lib/...` for further libraries), and we should avoid that if possible.  If we go that road, we should at least ensure that the zoom package still works on non-NixOS systems where only Nix and nixpkgs is used.  But again, maybe I'm misunderstanding your idea here.
