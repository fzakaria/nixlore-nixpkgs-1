From: "JumpIn-Git" <JumpIn-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: koofr
Date: Sat, 02 Nov 2024 11:07:43 +0000
Message-ID: <320272.c2452955488@nixpkgs.nixlore.dev>
In-Reply-To: <320272@nixpkgs.nixlore.dev>
References: <320272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320272#issuecomment-2452955488
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isnt it possible to just make koofr launch without autoupdate `koofr -update=false` and update the url manually? this works on arch linux:

PKGBUILD
```
# Maintainer: Serge K <arch@phnx47.net>

# https://github.com/phnx47/pkgbuilds

pkgname=koofr
pkgver=6002.b59bd52
pkgrel=1
pkgdesc="Managing your Koofr cloud drive"
arch=('x86_64')
url="https://koofr.eu/"
license=('custom')
depends=('gvfs' 'libudev.so')
options=(!strip)
source=("${pkgname}-${pkgver}-linux-${arch[0]}.tar.gz::https://app.koofr.net/dl/apps/linux64"
        "koofr.desktop")
sha512sums=('f62086ec5ddee18ac97a7314082326ad532832cd1a2020ae22209934054a9b1d91d53172133cc9c0008dd7664cd2c878f86e688f6b39422fc14c718a3b65d234'
            '27c27808ebe8e1d36be6714f2d42c89dd4e338bdf6e76af56c5aaf96197b69d4e96fe5b2a920aa5124bca2caeff88eaefeede90c8e1d695d6880de61936e74f1')

prepare() {
   cd "${pkgname}"
   rm "Install.desktop" "installer.sh"
}

package() {
  install -Dm644 "${pkgname}.desktop" "${pkgdir}/usr/share/applications/${pkgname}.desktop"

  cd "${pkgname}"

  install -dm755 "${pkgdir}/opt"
  cp -r "./" "${pkgdir}/opt/${pkgname}"

  install -d "${pkgdir}/usr/share/icons/hicolor/64x64/apps"
  ln -s "/opt/${pkgname}/icon.png" "${pkgdir}/usr/share/icons/hicolor/64x64/apps/${pkgname}.png"

  install -d "${pkgdir}/usr/bin"
  ln -s "/opt/${pkgname}/storagegui" "${pkgdir}/usr/bin/${pkgname}"
}
```
koofr.desktop
```
[Desktop Entry]
Name=Koofr
GenericName=Hybrid storage cloud
Exec=koofr -update=false
Terminal=false
Type=Application
Icon=koofr
Categories=Network;FileTransfer;Internet;
```
edit: nvm i have no idea what im saying.
