From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNOME updates 2024-08-06
Date: Tue, 06 Aug 2024 16:29:10 +0000
Message-ID: <332744.rc1705822247@nixpkgs.nixlore.dev>
In-Reply-To: <332744.patch.621e17a30a97@nixpkgs.nixlore.dev>
References: <332744@nixpkgs.nixlore.dev> <332744.patch.621e17a30a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332744#discussion_r1705822247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix

Potentially breaking changes:

-  [accessDialog: Restrict senders](https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/531ef1069b37e139e95dc4814181ed7397cf5cbb)
  - Looking at [Debian code search](https://codesearch.debian.net/search?q=org.freedesktop.impl.portal.Access&literal=1), there do not appear to be any consumers so it is probably fine. Curiously, Debian still reverts the [gnome-session change](https://sources.debian.org/src/gnome-session/46.0-5/debian/patches/debian/Revert-portals.conf-Let-GNOME-handle-the-Access-portal.patch/?hl=21#L21) that removed the portal implementation out of GNOME Shell, even though they now have gnome-shell 46.
- [Make startup animation use async functions throughout](https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/415aa66d32005e5c4166439a1f63245438d49672)
  - IIRC, Dash to Dock ~~mucks around with this code so it might get broken~~ It [no longer does](https://github.com/micheleg/dash-to-dock/commit/936b8663d8f55f43e2784f844ec61264e4a697fb) but other extensions might.
