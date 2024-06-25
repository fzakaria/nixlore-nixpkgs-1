From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-icon-theme: 46.0 -> 46.2
Date: Tue, 25 Jun 2024 20:01:34 +0000
Message-ID: <316416.c2189866131@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416#issuecomment-2189866131
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is already an issue in GNOME 46 according to [#315451 (comment)](https://github.com/NixOS/nixpkgs/issues/315451#issuecomment-2184713292), so let's not delay it any further and merge this.

This has been an issue long before GNOME 46 – in fact, GNOME 46 was actually one of the few releases that did **not** remove any icons. So I do not think there is much point in rushing it now.

> GNOME ignores the spec, and does not implement it.

There are multiple points where spec can be implemented: on “supplier” side (in icon themes) and on consumer side in apps (through GTK or ¿Qt/KDE libs?).

I am mostly interested in how the latter behave in the absence of inherited theme. The spec does not say anything on that topic.

> I still think on the distro side we should ship `adwaita-icon-theme-legacy` by default so that issues like these never occur.

We could do that for `gnome.nix` but we probably do not want that globally (e.g. in `config/xdg/icons.nix`).

And there is also the question of `adwaita-icon-theme` in `buildInputs`, which I still do not fully understand. We might need the propagation as Bobby suggests.
