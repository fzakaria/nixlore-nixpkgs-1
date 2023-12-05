From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Tue, 05 Dec 2023 23:32:10 +0000
Message-ID: <271508.c1841796268@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1841796268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix is source-based - it builds the binaries (and artifacts in general) from the sources.
Think like picking Archlinux but from the PKGBUILDS.

Despite being source-based, Nix can rely on local and remote binary caches to speedup the building.

Certainly, when a package source is updated, its old entry in the cache is invalidated and the new version is put in its place.

For an application like, say, Zsnes emulator, it affects only Zsnes.

On the other, for a library like, say, SDL, its update invalidates SDL and everything that uses SDL - zsnes, bochs, frets-on-fire, dosbox, mednafen... the list is huge.

And it applies to everything, from the core utilities like coreutils to desktops like XFCE.

[XKCD 2347](https://xkcd.com/2347/) provides a better visual analogy.
