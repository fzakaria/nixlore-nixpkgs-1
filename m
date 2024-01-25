From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Thu, 25 Jan 2024 08:06:48 +0000
Message-ID: <283701.c1909600743@nixpkgs.nixlore.dev>
In-Reply-To: <283701@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#issuecomment-1909600743
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone prefers the .deb they can use the following:
```nix
{ lib, stdenv, makeWrapper, fetchurl, dpkg, alsa-lib, atk, cairo, cups, dbus
, expat, fontconfig, freetype, gdk-pixbuf, glib, pango, mesa, nspr, nss, gtk3
, at-spi2-atk, gsettings-desktop-schemas, gobject-introspection, wrapGAppsHook
, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
, nghttp2, libudev0-shim, glibc, curl, openssl, autoPatchelfHook }:

let
  runtimeLibs = lib.makeLibraryPath [
    curl
    glibc
    libudev0-shim
    nghttp2
    openssl
    stdenv.cc.cc.lib
  ];
in stdenv.mkDerivation rec {
  pname = "insomnium";
  version = "0.2.3-a";

  src = fetchurl {
    url =
      "https://github.com/ArchGPT/insomnium/releases/download/core%40${version}/Insomnium.Core-${version}.deb";
    sha256 = "sha256-iKqum+Vop+qwy1EDFpi2tXge+fmERtOwnZlXjPpU8As=";
  };

  nativeBuildInputs =
    [ autoPatchelfHook dpkg makeWrapper gobject-introspection wrapGAppsHook ];

  buildInputs = [
    alsa-lib
    at-spi2-atk
    atk
    cairo
    cups
    dbus
    expat
    fontconfig
    freetype
    gdk-pixbuf
    glib
    pango
    gtk3
    gsettings-desktop-schemas
    libX11
    libXScrnSaver
    libXcomposite
    libXcursor
    libXdamage
    libXext
    libXfixes
    libXi
    libXrandr
    libXrender
    libXtst
    libxcb
    libxshmfence
    mesa # for libgbm
    nspr
    nss
  ];

  dontBuild = true;
  dontConfigure = true;
  dontWrapGApps = true;

  unpackPhase = "dpkg-deb -x $src .";

  installPhase = ''
    mkdir -p $out/share/insomnium $out/lib $out/bin

    mv usr/share/* $out/share/
    mv opt/Insomnium/* $out/share/insomnium

    ln -s $out/share/insomnium/insomnium $out/bin/insomnium
    sed -i 's|\/opt\/Insomnium|'$out'/bin|g' $out/share/applications/insomnium.desktop
  '';

  preFixup = ''
    wrapProgramShell "$out/bin/insomnium" \
        "''${gappsWrapperArgs[@]}" \
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations} --disable-gpu}" \
        --prefix LD_LIBRARY_PATH : ${runtimeLibs}
  '';

  meta = with lib; {
    description =
      "Fast local API testing tool that is privacy-focused and 100% local";
    homepage = "https://github.com/ArchGPT/insomnium";
    license = licenses.mit;
    maintainers = [ ];
  };

}
```
