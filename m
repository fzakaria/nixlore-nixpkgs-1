From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 02 Feb 2025 21:55:14 +0000
Message-ID: <375062.c2629573660@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2629573660
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would an upstream fix for this look like? We cannot have this be a meson option, `config.i18n.glibcLocales` is nixos configuration, so not known at build time of systemd.

Fair point. In that case, I guess patching is the way we usually handle stuff like this:
+ [0004-Add-some-NixOS-specific-unit-directories.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/0004-Add-some-NixOS-specific-unit-directories.patch#L68-L78)
+ [0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch#L63-L73)
+ [0008-localectl-use-etc-X11-xkb-for-list-x11.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch#L20-L21)

I guess adding new file to `/etc` and patching systemd is probably the way?
