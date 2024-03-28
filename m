From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: QtGain
Date: Thu, 28 Mar 2024 03:02:13 +0000
Message-ID: <299560.c2024312326@nixpkgs.nixlore.dev>
In-Reply-To: <299560@nixpkgs.nixlore.dev>
References: <299560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299560#issuecomment-2024312326
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can create a file nmed `qtgain.nix` with the following content:
```nix
{
  pkgs ? import <nixpkgs> {}
}:
pkgs.stdenv.mkDerivation(finalAttrs: {
  pname = "qtgain";
  version = "1.0.0";

  src = pkgs.fetchgit {
    url = "https://git.code.sf.net/p/qtgain/code";
    hash = "sha256-8k197qqJMlnrv01bpTF8iRawbj/2LWeSrxsPOdXCnT4=";
  };

  nativeBuildInputs = with pkgs;[
    qt5.qmake
    qt5.wrapQtAppsHook
  ];

  buildInputs = with pkgs;[
    qt5.qtbase
    mp3gain
    vorbisgain
    flac
    aacgain
  ];

  desktopItem = pkgs.makeDesktopItem {
    name = "QtGain";
    exec = "qtgain";
    icon = finalAttrs.meta.mainProgram;
    desktopName = finalAttrs.meta.mainProgram;
    categories = [ "Audio" ];
  };

  installPhase = ''
    mkdir -p $out/{bin,share}
    install -Dm0744 bin/qtgain $out/bin
    install -Dm0644 qtgain.png $out/share/pixmmaps/qtgain.png
  '';

  meta = with pkgs.lib; {
    homePage = "http://www.qt-apps.org/content/show.php/QtGain?content=56842";
    mainProgram = "qtgain";
    license = licenses.gpl2;
  };
})
```
and then run this command `nix-build derivation.nix` and that will create a symlink to a a directory under `/nix/store` where you can find you executable binary under the bin directory.
