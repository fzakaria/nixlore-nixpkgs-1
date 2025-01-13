From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Mon, 13 Jan 2025 09:02:00 +0000
Message-ID: <360101.c2586540369@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2586540369
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @uninsane and @azuwis for providing workarounds for Niri; these should let the file chooser work properly in Niri.

I'm just curious about how to effectively handle this type of runtime dependency. Many distributions, such as [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/xdg-desktop-portal-gnome/-/commit/1916ff26ad0c4044e827d983135055988a82a1c6) and [Debian](https://packages.debian.org/unstable/gnome/xdg-desktop-portal-gnome), add Nautilus as a runtime dependency for `xdg-desktop-portal-gnome`, which is somewhat similar to Nix's `propagatedUserEnvPkgs` (at least when a D-Bus service needs to be loaded).

> We do not generally like `propagatedUserEnvPkgs` because it is too broad on one hand, while not really working in many contexts. Instead, we prefer to use NixOS modules as the form of late binding.

As previously mentioned by @jtojnar, since `propagatedUserEnvPkgs` is not favored, should we consider adding the dependency as options / config in NixOS modules for Niri / `xdg-desktop-portal-gnome`?

Personally, I still prefer using `propagatedUserEnvPkgs` in this case if using `xdg-desktop-portal-gnome` outside of GNOME is being considered.
