From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Mon, 01 Jan 2024 17:33:34 +0000
Message-ID: <277807.c1873412327@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1873412327
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. Unless there is a compelling use case, the added complexity is not worth it IMO.

From a user's perspective: there's a `nixos` module called `services.calibre-server`, which would be nice to run on a headless *server*. It depends on `Qt` and somehow also (indirectly) on `gtk3` (see below). IMHO it's a reasonable expectation that such modules can be activated without pulling in (a huge number of) unnecessary dependencies. So one could consider that a good UX of enabling anything under `services.*` that is not primarily DE-related while remaining "headless" (i.e. without installing additional UI functionality) is a compelling use case?

And this PR only fixes the functionality that's already intended in the derivation, plus (to be fair) trying to pose a counter-argument to the proposed revert of the `*Supported` pkg arguments. (I do get the strong case against complexity and Gentoo-style "USE-flags", but I also strongly believe `nixpkgs` needs to support a number of "lean/optimised" use profiles (such as e.g. "headless", "wayland", "X"), which seems to be a road we're already on for a long time, it's just not enforced consistently. So maybe we need (additionally) an agreement in `nixpkgs` about "standardised/sanctioned" USE-flags-style boolean package arguments?)

> I am not familiar with the internal organization of Qt frameworks but at least for GNOME platform, there is a strict separation between GUI in GTK and non-graphical code in GLib, GObject and Gio libraries. So if a program supports a headless use, it would be possible to build it without GTK.

In the case triggering this issue, in fact `gtk3` apparently was being pulled in by `Qt` somehow (or maybe via `qtmultimedia <- gstreamer`?), but the target host is headless, and got by fine with `noXlibs` and without any `gtk`/`wayland`/etc. runtime stuff until now.
