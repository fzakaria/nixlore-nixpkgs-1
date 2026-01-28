From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qt6 quick projects by also linking missing metatypes jsons
Date: Wed, 28 Jan 2026 21:45:27 +0000
Message-ID: <298345.c3814092423@nixpkgs.nixlore.dev>
In-Reply-To: <298345@nixpkgs.nixlore.dev>
References: <298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298345#issuecomment-3814092423
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they removed the `qt6.full` option, you can use a similar flake, that has all the options listed:

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          cmake
          gdb
          qt6.qtbase
          # qt6.full has been removed. Please use individual packages instead.
          # List of packages retrived from
          # https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/default.nix
          qt6.qt3d
          qt6.qt5compat
          qt6.qtcharts
          qt6.qtconnectivity
          qt6.qtdatavis3d
          qt6.qtdeclarative
          qt6.qtdoc
          qt6.qtgraphs
          qt6.qtgrpc
          qt6.qthttpserver
          qt6.qtimageformats
          qt6.qtlanguageserver
          qt6.qtlocation
          qt6.qtlottie
          qt6.qtmultimedia
          qt6.qtmqtt
          qt6.qtnetworkauth
          qt6.qtpositioning
          qt6.qtsensors
          qt6.qtserialbus
          qt6.qtserialport
          qt6.qtshadertools
          qt6.qtspeech
          qt6.qtquick3d
          qt6.qtquick3dphysics
          qt6.qtquickeffectmaker
          qt6.qtquicktimeline
          qt6.qtremoteobjects
          qt6.qtsvg
          qt6.qtscxml
          qt6.qttools
          qt6.qttranslations
          qt6.qtvirtualkeyboard
          qt6.qtwayland
          qt6.qtwebchannel
          qt6.qtwebengine
          qt6.qtwebsockets
          qt6.qtwebview

          qtcreator

          # this is for the shellhook portion
          qt6.wrapQtAppsHook
          makeWrapper
          bashInteractive
        ];
        # set the environment variables that Qt apps expect
        shellHook = ''
          export QT_QPA_PLATFORM=wayland
          bashdir=$(mktemp -d)
          makeWrapper "$(type -p bash)" "$bashdir/bash" "''${qtWrapperArgs[@]}"
          exec "$bashdir/bash"
        '';
      };
    };
}

```
