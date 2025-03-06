From: "lap1nou" <lap1nou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: remotedesktopmanager, rdm, remote desktop manager
Date: Thu, 06 Mar 2025 03:02:29 +0000
Message-ID: <312937.c2702669509@nixpkgs.nixlore.dev>
In-Reply-To: <312937@nixpkgs.nixlore.dev>
References: <312937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312937#issuecomment-2702669509
X-GitHub-Login: lap1nou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @muratcabuk,

Thank you for you tries, someone managed to build it: https://github.com/Dines97/nixos-config/blob/69cb5362b17fd1df980a9f06b688aaf7b16bc11c/overlays/remote-desktop-manager/default.nix, but it's an older version, I tested it and it seems to work fine.

Have you got any news since then ?

EDIT:

Ok I actually managed to make the version `2024.3.2.13` work, here is the derivation:
```nix
{ lib, pkgs, ... }:
pkgs.stdenv.mkDerivation rec {
  name = "rdm";
  version = "2024.3.2.13";

  src = pkgs.fetchurl {
    url = "https://cdn.devolutions.net/download/Linux/RDM/${version}/RemoteDesktopManager_${version}_amd64.deb";
    sha256 = "sha256-WOivRK2MaPDr3258KK80dW3KuCACuzu2rLG49kta/t0=";
  };

  nativeBuildInputs = [
    pkgs.dpkg
    pkgs.makeWrapper
    pkgs.autoPatchelfHook
  ];

  dontConfigure = true;
  dontBuild = true;

  buildInputs = [ 
    pkgs.xorg.libXext
    pkgs.libxcrypt-legacy
    pkgs.xorg.libSM
    pkgs.cups
    pkgs.vte
    pkgs.krb5
    pkgs.lttng-ust_2_12
    pkgs.webkitgtk
    pkgs.libsoup_3
    pkgs.stdenv.cc.cc.lib
    pkgs.alsa-lib
    pkgs.webkitgtk_4_1
    ];

  unpackPhase = ''
    dpkg-deb -x $src $out
  '';

  installPhase = ''
    mkdir -p $out/usr/bin

    ln -s $out/bin/remotedesktopmanager $out/usr/bin/remotedesktopmanager
  '';

  postFixup = ''
    echo "exec $out/usr/lib/devolutions/RemoteDesktopManager/RemoteDesktopManager \$@" > $out/bin/remotedesktopmanager
    wrapProgram $out/usr/lib/devolutions/RemoteDesktopManager/RemoteDesktopManager --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [pkgs.icu pkgs.gtk3-x11 pkgs.openssl]};
  '';
}
```
