From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: init at 23.12.1
Date: Fri, 19 Jan 2024 12:47:34 +0000
Message-ID: <267858.c1900354228@nixpkgs.nixlore.dev>
In-Reply-To: <267858@nixpkgs.nixlore.dev>
References: <267858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267858#issuecomment-1900354228
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine for me, but the application launches as a blank screen. Assuming it is something to do with video drivers + wayland/hyprland.

I've attempted building from .deb instead of .appimage and builds and looks fine, but can't send any requests :exploding_head: 

```nix
{ stdenv, dpkg, curl, glib, libsoup, cairo, pango, gtk3-x11, gdk-pixbuf, webkitgtk, openssl, desktop-file-utils, hicolor-icon-theme
, autoPatchelfHook, fetchurl, lib, makeDesktopItem }:
# Dependencies
# https://aur.archlinux.org/packages/hoppscotch-app-bin
let
  name = "hoppscotch";
  version = "23.12.2";

  desktopItem = makeDesktopItem {
    categories = [ "Development" ];
    desktopName = "Hoppscotch";
    exec =
      "WEBKIT_DISABLE_COMPOSITING_MODE=1 hoppscotch-app %U"; # https://github.com/tauri-apps/tauri/issues/4315
    icon = name;
    inherit name;
  };

  icon = fetchurl {
    url =
      "https://raw.githubusercontent.com/hoppscotch/hoppscotch/20${version}/packages/hoppscotch-common/public/logo.svg";
    hash = "sha256-Njbc+RTKSOziXo0H2Mv7RyNI5CLZNkJLUr/PatyrK9E=";
  };
in stdenv.mkDerivation rec {
  inherit name version;

  src = fetchurl {
    url =
      #"https://github.com/hoppscotch/releases/releases/download/v${version}-1/Hoppscotch_linux_x64.deb";
      "https://github.com/liudonghua123/hoppscotch-app/releases/latest/download/hoppscotch-app-linux-${version}_amd64.deb";
    hash = "sha256-Ajp2Oiox3v1OTIZg/vtZj/eftTUHieEvwJfpXxoU2jI=";
  };

  dontBuild = true;
  dontConfigure = true;
  dontWrapGApps = true;

  nativeBuildInputs = [ dpkg autoPatchelfHook ];
  buildInputs = [ glib libsoup cairo pango gtk3-x11 gdk-pixbuf webkitgtk openssl desktop-file-utils hicolor-icon-theme  ];

  unpackPhase = "dpkg-deb -x $src $out";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/share
    cp -av $out/usr/bin/hoppscotch-app $out/bin/hoppscotch-app
    cp -av $out/usr/share/* $out/share
    rm -rf $out/usr
    runHook postInstall
  '';

  extraInstallCommands = ''
    install -D ${icon} $out/share/icons/hicolor/scalable/apps/${name}.svg

    mkdir -p $out/share/applications
    cp -r ${desktopItem} $out/share/applications/${name}.desktop
  '';

  meta = with lib; {
    description = "👽 Open-source API development ecosystem";
    longDescription = ''
      Hoppscotch is a lightweight, web-based API development suite.
    '';
    homepage = "https://hoppscotch.com";
    downloadPage = "https://hoppscotch.com/downloads";
    changelog = "https://hoppscotch.com/changelog";
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
```
