From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 09 Jun 2024 23:51:15 +0000
Message-ID: <308097.c2156892335@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2156892335
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PassiveLemon Hey I was testing @mihranmashhud's derivation of the latest ALVR a few weeks back and it actually was working for me at the time! I came across it over in the ALVR discord. They used the `alvr_streamer_linux.tar.gz` file that ALVR now packages for Linux too!


```
{
  stdenv,
  lib,
  fetchurl,
  autoPatchelfHook,
  libva,
  alsa-lib,
  vulkan-loader,
  libvdpau,
  libunwind,
  wayland,
  libGL,
  libxkbcommon, openssl, x264, libdrm, ffmpeg, brotli, xvidcore,
}: let
  desktopEntry = ./alvr.desktop;
  icons = ./icons;
in
  stdenv.mkDerivation rec {
    pname = "alvr-latest";
    version = "20.8.0";

    src = fetchurl {
      url = "https://github.com/alvr-org/ALVR/releases/download/v${version}/alvr_streamer_linux.tar.gz";
      hash = "sha256-qEbHFmh0iDv+Pc/w+NF8gehHw47QZ71xjnBl2j8zFiE=";
    };

    nativeBuildInputs = [
      autoPatchelfHook
    ];

    buildInputs = [
      alsa-lib
      libunwind
      libva
      libvdpau
      stdenv.cc.cc
      vulkan-loader
    ];

    runtimeDependencies = [
      openssl
      wayland
      libxkbcommon
      libGL
      x264
      libdrm
      ffmpeg
      brotli
    ];

    sourceRoot = ".";

    installPhase = "
    runHook preInstall

    mkdir $out
    cp -r alvr_streamer_linux/* $out
    install -Dm444 ${desktopEntry} -t $out/share/applications
    cp -r ${icons} $out/share

    runHook postInstall
  ";
  }
```
