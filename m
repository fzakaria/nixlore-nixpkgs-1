From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webp-pixbuf-loader: fix cross-comilation
Date: Thu, 06 Jun 2024 14:48:31 +0000
Message-ID: <315119.c2152732067@nixpkgs.nixlore.dev>
In-Reply-To: <315119@nixpkgs.nixlore.dev>
References: <315119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315119#issuecomment-2152732067
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably OK to target master if you want, since it only affects cross?

can confirm that everything works as expected with this patch (epiphany web browser, loupe image viewer, fractal matrix client, ...), x86_64 -> aarch64 cross compilation.

i'd strongly encourage including more explanation in the `postInstall` for why we do this though (maybe a link to an upstream issue or relevant code), because i suspect the long term thing here is to fix upstream.

i recall patching `if not meson.is_cross_build()` (from the gdk-pixbuf changeset linked earlier) to be `if true` and building a whole system (webp-pixbuf-thumbnailer included) just fine ~18 mo ago, but i can't remember why i moved away from that approach (maybe it required emulation).
