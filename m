From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: does not check for userscripts from `/etc/mpv/scripts/`
Date: Wed, 09 Apr 2025 21:09:40 +0000
Message-ID: <397333.c2791004909@nixpkgs.nixlore.dev>
In-Reply-To: <397333@nixpkgs.nixlore.dev>
References: <397333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397333#issuecomment-2791004909
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at how Arch does it, they don't set `prefix` in a a way that mentions `$pkgdir`,they just set it to `/usr`:

https://gitlab.archlinux.org/archlinux/packaging/packages/meson/-/blob/main/arch-meson?ref_type=heads#L5

In fact they put `$pkgdir` in `destdir` instead:

https://gitlab.archlinux.org/archlinux/packaging/packages/mpv/-/blob/main/PKGBUILD?ref_type=heads#L72

I'll look into that approach.
