From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open link in plex-desktop
Date: Sun, 27 Oct 2024 18:13:56 +0000
Message-ID: <349158.c2440123642@nixpkgs.nixlore.dev>
In-Reply-To: <349158@nixpkgs.nixlore.dev>
References: <349158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349158#issuecomment-2440123642
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might have a fix. After experimenting a bit more, I noticed I have the same problem if I use `portal.xdgOpenUsePortal` in the xdg home manager module, but if I set it in the nixos module, the issue goes away. [They have identical options](https://github.com/nix-community/home-manager/blob/2f23fa308a7c067e52dfcc30a0758f47043ec176/modules/misc/xdg-portal.nix#L48) but there seems to be a conflict between the two implementations that's making something incompatible.

In other words try setting `xdg.portal.xdgOpenUsePortal` (and other relevant settings) in a nixos configuration.nix instead (like [this](https://github.com/George-Miao/nix-config/blob/183c94c75deda0544193d0b5f97f88ad6b940ac9/machine/Everest/default.nix) one?), reboot, and see if links work.
