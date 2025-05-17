From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Sat, 17 May 2025 03:53:30 +0000
Message-ID: <407724.c2888036305@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#issuecomment-2888036305
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way how did you force an application to run under xwayland?

The most obvious way is to just clear the `WAYLAND_DISPLAY` env var, e.g.

```
WAYLAND_DISPLAY= ruffle
```

> On the Gapps wrapper I think it would just be handled by the desktop portal the compositor uses (which I think is `xdg-desktop-portal-gtk` for sway don't quote me on that) and I'm not sure how glib schemas would play with that. I'd like to do further testing in non-GNOME environments from now on. Ruffle on GNOME also uses the correct `xdg-desktop-portal-gnome` (libadwaita file picker) instead of the gtk file picker if you were wondering.

I think the file chooser will always go through portals, so that part should be safe since it will be out-of-process. If we don't have any known cases where we run into this then I'm fine dropping the dependency for now. I don't _think_ the file dialog works without having portals setup; Other Rust software packages (Zed) don't seem to have fallbacks either.
