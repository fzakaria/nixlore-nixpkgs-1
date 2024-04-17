From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 17 Apr 2024 10:09:17 +0000
Message-ID: <304746.c2060904030@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2060904030
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a modded version of the package for only x86_64 UEFI and x86 BIOS:
```nix
{
  pkgs ? import <nixpkgs> { },
  # Helpers
  stdenv ? pkgs.stdenv
, fetchurl ? pkgs.fetchurl
, lib ? pkgs.lib
, # Dependencies
  llvmPackages ? pkgs.llvmPackages
, mtools ? pkgs.mtools
, nasm ? pkgs.nasm
}:

let
  version = "7.3.1";
in
# The output of the derivation is a tool to create bootable images using Limine
# as bootloader for various platforms and corresponding binary and helper files.
stdenv.mkDerivation {
  inherit version;
  pname = "limine";
  # We don't use the Git source but the release tarball, as the source has a
  # `./bootstrap` script performing network access to download resources.
  # Packaging that in Nix is very cumbersome.
  src = fetchurl {
    url = "https://github.com/limine-bootloader/limine/releases/download/v${version}/limine-${version}.tar.gz";
    sha256 = "sha256-xlOBBb281W9QT5Fv2Hgw/eyh7K3oyaNY1yU6WktbFro=";
  };

  nativeBuildInputs = [
    llvmPackages.bintools
    # gcc is used for the host tool, while clang is used for the bootloader.
    llvmPackages.clang
    llvmPackages.lld
    mtools
    nasm
  ];

  configureFlags = [
    "--enable-bios-cd"
    "--enable-uefi-x86_64"
  ];

  installFlags = [ "destdir=$out" "manprefix=/share" ];

  outputs = [ "out" "doc" "dev" "man" ];

  meta = with lib; {
    homepage = "https://limine-bootloader.org/";
    description = "Limine Bootloader";
    # Caution. Some submodules have different licenses.
    license = [
      licenses.bsd2 # limine, flanterm
      licenses.bsd0 # freestanding-toolchain, freestanding-headers
      licenses.asl20 # cc-runtime
      licenses.mit # limine-efi, stb
      licenses.zlib # tinf
    ];
    # The platforms on that the Liminine binary and helper tools can run, not
    # necessarily the platforms for that bootable images can be created.
    platforms = platforms.unix;
    maintainers = [
      maintainers._48cf
      maintainers.phip1611
    ];
  };
}

```
Trying to build with this on macOS + Rosetta 2 (so x86_64 Nix packages are included as well as aarch64), and now I'm getting errors from lld about unknown arguments.

https://gist.github.com/T-O-R-U-S/51c181c1aacd2acc45759f3eee11929f
