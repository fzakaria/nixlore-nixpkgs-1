From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KOReader segmentation fault
Date: Sat, 20 Jul 2024 09:44:48 +0000
Message-ID: <316621.c2241064930@nixpkgs.nixlore.dev>
In-Reply-To: <316621@nixpkgs.nixlore.dev>
References: <316621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316621#issuecomment-2241064930
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get 2024.04 (unstable channel) and the latest 2024.07 running by replacing the built-in libzstd with nixpkgs one:
```Nix
{
  lib,
  stdenv,
  fetchurl,
  makeWrapper,
  fetchFromGitHub,
  dpkg,
  glib,
  gnutar,
  gtk3-x11,
  luajit,
  sdcv,
  SDL2,
  zstd,
}: 
let
  luajit_lua52 = luajit.override {enable52Compat = true;};
in
  stdenv.mkDerivation rec {
    pname = "koreader";
    version = "2024.07";

    src =
      if stdenv.isAarch64
      then
        fetchurl {
          url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-arm64.deb";
          hash = "sha256-KrkY1lTwq8mIomUUCQ9KvfZqinJ74Y86fkPexsFiOPg=";
        }
      else
        fetchurl {
          url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
          hash = "sha256-Xs9Ci5a3FntRwb6kkn1dCGh62pjj/TF154IG1uiDpRQ=";
        };

    src_repo = fetchFromGitHub {
      repo = "koreader";
      owner = "koreader";
      rev = "v${version}";
      fetchSubmodules = true;
      hash = "sha256-IBGyjw9mzSOBY4GpeHab+aUYh1+Sb0ErfQsc2goO3cM=";
    };

    sourceRoot = ".";
    nativeBuildInputs = [makeWrapper dpkg];
    buildInputs = [
      glib
      gnutar
      gtk3-x11
      luajit_lua52
      sdcv
      SDL2
      zstd.out
    ];
    unpackCmd = "dpkg-deb -x ${src} .";

    dontConfigure = true;
    dontBuild = true;

    installPhase = ''
      mkdir -p $out
      cp -R usr/* $out/
      ln -sf ${luajit_lua52}/bin/luajit $out/lib/koreader/luajit
      ln -sf ${sdcv}/bin/sdcv $out/lib/koreader/sdcv
      ln -sf ${gnutar}/bin/tar $out/lib/koreader/tar
      ln -sf ${zstd.out}/lib/libzstd.so $out/lib/koreader/libs/libzstd.so.1
      find ${src_repo}/resources/fonts -type d -execdir cp -r '{}' $out/lib/koreader/fonts \;
      find $out -xtype l -print -delete
      wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [gtk3-x11 SDL2 glib stdenv.cc.cc.lib]
      }
    '';

    meta = with lib; {
      homepage = "https://github.com/koreader/koreader";
      changelog = "https://github.com/koreader/koreader/releases/tag/v${version}";
      description = "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
      mainProgram = "koreader";
      sourceProvenance = with sourceTypes; [binaryNativeCode];
      platforms = ["aarch64-linux" "x86_64-linux"];
      license = licenses.agpl3Only;
      maintainers = with maintainers; [contrun neonfuz];
    };
  }
```
However, this is really fragile and prone to breaking, so I won't open PR myself (but anyone is free to do so).
`Failed to allocate ZSTD decompression buffer` error occurs during one time data migration to the latest version, so I was forced to do `rm -rf ~/.config/koreader` to get it running.
Ideally, packages like this should be built from source, but koreader seems very complicated.
