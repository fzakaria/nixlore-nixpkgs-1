From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Fri, 07 Jun 2024 11:10:48 +0000
Message-ID: <315119.c2154617977@nixpkgs.nixlore.dev>
In-Reply-To: <315119@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#issuecomment-2154617977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'd strongly encourage including more explanation in the `postInstall` for why we do this though (maybe a link to an upstream issue or relevant code), because i suspect the long term thing here is to fix upstream.
> 

Upstream thinks this is not necessary because the icon cache will be build with host binaries during the package process anyway.

> probably OK to target master if you want, since it only affects cross?
> 
> can confirm that everything works as expected with this patch (epiphany web browser, loupe image viewer, fractal matrix client, ...), x86_64 -> aarch64 cross compilation.
> 
> i'd strongly encourage including more explanation in the `postInstall` for why we do this though (maybe a link to an upstream issue or relevant code), because i suspect the long term thing here is to fix upstream.

Linked to the upstream issue.
 
> i recall patching `if not meson.is_cross_build()` (from the gdk-pixbuf changeset linked earlier) to be `if true` and building a whole system (webp-pixbuf-thumbnailer included) just fine ~18 mo ago, but i can't remember why i moved away from that approach (maybe it required emulation).

That did not work for me, there some more dependencies that don't cross-build
