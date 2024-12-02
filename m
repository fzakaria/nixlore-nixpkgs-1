From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Mon, 02 Dec 2024 06:15:05 +0000
Message-ID: <360101.c2510666277@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2510666277
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `xdg-desktop-portal-gnome` is installed and `xdg.portal` is enabled, GTK4 applications will default to opening the FileChooser through the portal, even if GTK_USE_PORTAL is not set. If there is no Nautilus in the environment, the FileChooser will be unable to open.

For GNOME users, Nautilus is typically installed, so this issue will not arise. Adding the `propagatedUserEnvPkgs` will not have any negative side effects for GNOME users either.

For non-GNOME users who are using `xdg-desktop-portal-gnome`, such as myself using [Niri](https://github.com/YaLTeR/niri/wiki/Important-Software#portals), I encountered this issue because Nautilus was not installed. Adding Nautilus as a dependency for `xdg-desktop-portal-gnome` will allow users who do not using GNOME to use the FileChooser properly.
