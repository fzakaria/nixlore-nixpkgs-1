From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Sat, 17 May 2025 02:18:59 +0000
Message-ID: <407724.c2887978551@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#issuecomment-2887978551
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at `pkgs/by-name/bo/boilr/package.nix` and I found the list of xorg packages that complete the winit x11 backend. I tested this with GNOME under xorg and it launches properly. 

By the way how did you force an application to run under xwayland? 

I second on wanting to build a NixOS test for ruffle to make this easier, something like what's done in `nixos/tests/freetube.nix` for example.

On the Gapps wrapper I think it would just be handled by the desktop portal the compositor uses (which I think is `xdg-desktop-portal-gtk` for sway don't quote me on that) and I'm not sure how glib schemas would play with that.  I'd like to do further testing in non-GNOME environments from now on. Ruffle on GNOME also uses the correct `xdg-desktop-portal-gnome` (libadwaita file picker) instead of the gtk file picker if you were wondering.
