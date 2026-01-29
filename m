From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qt6 quick projects by also linking missing metatypes jsons
Date: Thu, 29 Jan 2026 15:58:30 +0000
Message-ID: <298345.c3818593024@nixpkgs.nixlore.dev>
In-Reply-To: <298345@nixpkgs.nixlore.dev>
References: <298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298345#issuecomment-3818593024
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another change that I had to make, inspired by [clearcmos](https://github.com/clearcmos/nixos/blob/main/shells/qt6-simc.nix)

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      qtEnv = pkgs.qt6.env "qt6-simc-${pkgs.qt6.qtbase.version}" [
        # qt6.full has been removed. Please use individual packages instead.
        # List of packages retrived from
        # https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/default.nix
        pkgs.qt6.qtbase
        pkgs.qt6.qtwebengine
        pkgs.qt6.qttools
        pkgs.qt6.qtdeclarative
        pkgs.qt6.qt5compat
        pkgs.qt6.qtwebchannel
        pkgs.qt6.qtpositioning
      ];
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          qtEnv
          qt6.qtbase

          cmake
          gnumake
          gcc
          gdb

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

          echo "Entering Qt6 development environment"

          # Set up Qt6 library paths for linking
          export QT_PLUGIN_PATH="${qtEnv}/lib/qt-6/plugins"
          export QML_IMPORT_PATH="${qtEnv}/lib/qt-6/qml"
          export QT_QPA_PLATFORM_PLUGIN_PATH="${qtEnv}/lib/qt-6/plugins/platforms"

          # Additional Qt6 library paths
          export PKG_CONFIG_PATH="${qtEnv}/lib/pkgconfig:$PKG_CONFIG_PATH"
        '';
      };
    };
}
```
Note that without the QML_IMPORT_PATH the editor would always get confused over standard imports like "Window"
