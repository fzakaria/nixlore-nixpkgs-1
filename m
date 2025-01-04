From: "knoxode" <knoxode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Snapgene
Date: Sat, 04 Jan 2025 15:22:41 +0000
Message-ID: <368835.c2571332583@nixpkgs.nixlore.dev>
In-Reply-To: <368835@nixpkgs.nixlore.dev>
References: <368835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368835#issuecomment-2571332583
X-GitHub-Login: knoxode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone trying to build this, I did try to resolve this myself. But I really am a Nix noob, and wrote a flake.nix file (below), which gets the software "running" but doesn't have the SSL backend working, so you can use a license, or a trial copy.

```{nix}
{
  description = "Nix flake for the SnapGene software";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [ "openssl-1.1.1w" ];
      };
    };
  in {
    packages.${system}.default = pkgs.stdenv.mkDerivation rec {
      pname = "snapgene";
      version = "8.0.1";
      _pkgver_major = "8";
      _pkgver_major_middle = "8.0";

      src = pkgs.fetchurl {
        url = "https://cdn.snapgene.com/downloads/SnapGene/${_pkgver_major}.x/${_pkgver_major_middle}/${version}/${pname}_${version}_linux.rpm";
        sha256 = "10xqyrzybjy6dfgbzdhjyylm6xnwbqwccw1r1p1312j52cjydf32";
      };

      nativeBuildInputs = [
        pkgs.rpm
        pkgs.autoPatchelfHook
        pkgs.makeWrapper
        pkgs.cpio
        pkgs.qt6.wrapQtAppsHook
      ];

      buildInputs = with pkgs; [
        qt6.qtbase
        qt6.qtwebchannel
        qt6.qt5compat
        qt6.qtdeclarative
        qt6.qtpositioning
        qt6.qtsvg
        qt6.qtwebengine
        kdePackages.qca
        xorg.libSM
        fontconfig
        nspr
        xz
        expat
        glibc
        gcc
        libcxx
        libcxxrt
        dbus
        krb5
        xorg.libxcb
        libxkbcommon
        xorg.xcbutil
        xorg.libX11
        xorg.libxkbfile
        xorg.xcbutilkeysyms
        xorg.xcbutilrenderutil
        nss
        hicolor-icon-theme
        xorg.libICE
        libglvnd
        xorg.libXext
        openssl_1_1
        zlib
        llvmPackages.openmp
      ];

      unpackPhase = ''
        rpm2cpio $src | cpio -idmv
      '';

      installPhase = ''
        # Install the extracted files
        mkdir -p $out/opt
        cp -r opt/* $out/opt/

        mkdir -p $out/usr/bin
        cp $out/opt/gslbiotech/snapgene/snapgene $out/usr/bin/

        # Modify the shell script to reference the Nix store path and set QT_QPA_PLATFORM
        sed -i "s|$(placeholder "INSTALLED_DIR")/snapgene \"\$@\"|QT_QPA_PLATFORM=\"xcb\" $out/opt/gslbiotech/snapgene/snapgene \"\$@\"|" \
          $out/opt/gslbiotech/snapgene/snapgene.sh

        chmod a+x $out/usr/bin/snapgene

        # Create symlink for the license
        mkdir -p $out/usr/share/licenses/$pname
        ln -s /opt/gslbiotech/snapgene/resources/licenseAgreement.html \
          $out/usr/share/licenses/$pname/LICENSE.html
      '';

      meta = with pkgs.lib; {
        description = "Software for plasmid mapping, primer design, and restriction site analysis";
        homepage = "https://www.snapgene.com/about";
        license = licenses.unfreeRedistributable;
        maintainers = [];
        platforms = platforms.linux;
      };
    };
  };
}
```
