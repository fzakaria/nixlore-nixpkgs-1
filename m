From: "kolmodin" <kolmodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: fails to launch on aarch64-darwin
Date: Wed, 04 Nov 2026 22:30:21 +0000
Message-ID: <383860.c6643793790@nixpkgs.nixlore.dev>
In-Reply-To: <383860@nixpkgs.nixlore.dev>
References: <383860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383860#issuecomment-6643793790
X-GitHub-Login: kolmodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #516039 (merged 2026-08-26).

The crash was not really a missing icon. librsvg's gdk-pixbuf SVG loader was broken on Darwin, so gdk-pixbuf could not load any SVG icons:

- It was installed as `libpixbufloader_svg.dylib`, but gdk-pixbuf only loads `*.so` modules, so the loader never got into `loaders.cache`.
- It linked to librsvg as `@rpath/librsvg-2.2.dylib` with no RPATH set.

#516039 patches librsvg's `meson_install.py` on Darwin to rename the loader to `.so` and fix its install names.

I tested on **aarch64-darwin** with master at 90100eaa0ab8f5c8e6b5f015a3a77dde84b8c5ac (`inkscape-1.4.4`, `librsvg-2.62.3`):

- `lib/gdk-pixbuf-2.0/2.10.0/loaders/` contains `libpixbufloader-svg.so`
- `loaders.cache` has the `"svg"` entry
- `otool -L` shows the loader linking to the absolute path `…/librsvg-2.62.3/lib/librsvg-2.2.dylib`
- inkscape starts and draws its icons correctly

I think this issue can be closed.
