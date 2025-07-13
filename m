From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: libfprint supporting 27c6:521d
Date: Sun, 13 Jul 2025 18:31:15 +0000
Message-ID: <424877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424877
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made my [own package](https://github.com/barsikus007/config/blob/a3dd9c4fa118c2e4ee03c8e040a4a587daa903d4/nix/packages/libfprint-27c6-521d.nix) based on [27c6:5110](https://github.com/lzc256/nur/blob/cfd1202a2b6988f408ef1116464c894f6d8d69be/pkgs/libfprint-27c6-5110/default.nix) one, but it doesn't builds after 25.05 anymore (I can't get why, and really appreciate any help with that) (it 100% builds at nixos/nixpkgs?ref=9b5ac7ad45298d58640540d0323ca217f32a6762, which is part of nixos-24.11 branch)

Also, there is [AUR package](https://aur.archlinux.org/packages/libfprint-goodix-521d), based on unstable branch of original repo, with this PKGBUILD:
```bash
# Maintainer: Michael Teuscher <michael.teuscher+aur@pm.me>
pkgname=libfprint-goodix-521d
_pkgdirname=libfprint
pkgver=1.94.1
pkgrel=9
pkgdesc="Library for fingerprint readers - For Goodix 521d and 538d"
arch=(x86_64)
url="https://fprint.freedesktop.org/"
license=(LGPL)
depends=('libgusb>=0.3.0' nss pixman)
makedepends=(git gobject-introspection gtk-doc 'meson>=0.49.0' cmake pkg-config libgudev)
checkdepends=()
optdepends=()
provides=(libfprint libfprint-2.so libfprint-goodix-521d libfprint-2.so=2.64)
conflicts=(libfprint)
groups=(fprint)
source=("git+https://github.com/infinytum/libfprint.git#branch=unstable")
sha256sums=('SKIP')

prepare() {
  sed -i "/common_cflags = cc.get_supported_arguments(\[/a \    '-Wno-incompatible-pointer-types'," ${_pkgdirname}/meson.build
}

build() {
  arch-meson $_pkgdirname build
  ninja -C build
}

package() {
  DESTDIR="$pkgdir" meson install -C build
}
```
Also, this is possibly works with 538d sensor
(and you still need to patch firmware before using this driver, maybe we need to write about this in wiki)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424877
