From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: QtGain
Date: Thu, 28 Mar 2024 02:13:21 +0000
Message-ID: <299560.c2024276441@nixpkgs.nixlore.dev>
In-Reply-To: <299560@nixpkgs.nixlore.dev>
References: <299560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299560#issuecomment-2024276441
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NurzumSpassda I created this derivation to package `qtgain`:
```nix
{ lib
, fetchgit
, stdenv
, qt5
, makeDesktopItem
# These followwing dependencies are optional but are needed for more support
, mp3gain
, vorbisgain
, flac
, aacgain
}:
stdenv.mkDerivation(finalAttrs: {
  pname = "qtgain";
  version = "1.0.0";

  src = fetchgit {
    url = "https://git.code.sf.net/p/qtgain/code";
    hash = "sha256-8k197qqJMlnrv01bpTF8iRawbj/2LWeSrxsPOdXCnT4=";
  };

  nativeBuildInputs = [
    qt5.qmake
    qt5.wrapQtAppsHook
  ];

  buildInputs = [
    qt5.qtbase
    mp3gain
    vorbisgain
    flac
    aacgain
  ];

  desktopItem = makeDesktopItem {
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

  meta = with lib; {
    homePage = "http://www.qt-apps.org/content/show.php/QtGain?content=56842";
    mainProgram = "qtgain";
    license = licenses.gpl2;
  };
})
``` 
I saw no point in creating a PR and waiting for it to be merged as the last update on upstream was 4 years ago. you can test this derivation and get back to me.Thx
