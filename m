From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odamex: missing desktop files
Date: Wed, 07 Aug 2024 04:57:57 +0000
Message-ID: <330272.c2272618573@nixpkgs.nixlore.dev>
In-Reply-To: <330272@nixpkgs.nixlore.dev>
References: <330272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330272#issuecomment-2272618573
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are static linked.
I don't know about sdl
``` nix
(import <nixpkgs> { }).callPackage (
  {
    lib,
    stdenv,
    fetchFromGitHub,
    cmake,
    pcre2,

    jsoncpp,
    portmidi,
    zlib,
    curl,
    libpng,
    pkg-config,
    makeWrapper,
    SDL2,
    SDL2_mixer,
    SDL2_net,
    wxGTK32,
    miniupnpc,
    enableUPnP ? true,
    enablePortmini ? true,
    makeDesktopItem,
    copyDesktopItems,

  }:

  stdenv.mkDerivation rec {
    pname = "odamex";
    version = "10.5.0";

    src = fetchFromGitHub {
      owner = "odamex";
      repo = "odamex";
      rev = version;
      hash = "sha256-zwRzirrtwyZdSF/zrLfF4/KnGxyYpmE7bYgiOwVT+DM=";
      fetchSubmodules = true;
    };

    nativeBuildInputs = [
      pkg-config
      makeWrapper
      cmake
      copyDesktopItems
    ];
    buildInputs = [
      SDL2
      SDL2_mixer
      SDL2_net
      wxGTK32
      zlib
      curl
      pcre2
      jsoncpp

      libpng
    ] ++ lib.optionals enableUPnP [ miniupnpc ] ++ lib.optionals enablePortmini [ portmidi ];

    desktopItems = [
      (makeDesktopItem {
        name = "odalaunch";
        desktopName = "Odalaunch";
        exec = "odalaunch";
        icon = "odalaunch";
        type = "Application";
        comment = "Server Browser for Odamex";
        categories = [
          "Game"
          "ActionGame"
        ];
      })

      (makeDesktopItem {
        name = "odamex";
        desktopName = "Odamex";
        exec = "odamex -waddir /usr/share/doom"; # TODO replace in after phase
        icon = "odamex";
        type = "Application";
        comment = "A Doom multiplayer game engine";
        categories = [
          "Game"
          "ActionGame"
        ];
      })

      (makeDesktopItem {
        desktopName = "Odamex server";
        name = "odasrv";
        exec = "odasrv";
        icon = "odasrv";
        type = "Application";
        terminal = true;
        comment = "Run an Odamex game server";
        categories = [
          "Network"

        ];
      })

    ];

    meta = {
      description = "Odamex - Online Multiplayer Doom port with a strong focus on the original gameplay while providing a breadth of enhancements";
      homepage = "https://github.com/odamex/odamex";
      changelog = "https://github.com/odamex/odamex/blob/${version}/CHANGELOG";
      license = lib.licenses.gpl2Only;
      maintainers = with lib.maintainers; [ ];
      mainProgram = "odamex";
      platforms = lib.platforms.all;
    };
  }
) { }
```
