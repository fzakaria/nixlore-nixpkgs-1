From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitsas: 4.0.5 -> 5.7
Date: Sat, 12 Oct 2024 14:38:22 +0000
Message-ID: <347308.c2408587345@nixpkgs.nixlore.dev>
In-Reply-To: <347308@nixpkgs.nixlore.dev>
References: <347308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347308#issuecomment-2408587345
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @itepastra : I missed that little detail on how to change it to use qt6. 
While trying this out, I made a flake for the "kitupiikki" or "kitsas" (this might be usable for those who are interested more deeply in this or sometimes for some reason need a version that is not available on nixpkgs).

```
# Get the sources from https://github.com/artoh/kitupiikki
# Modify paketoi-Linux-qt6.sh file in the following way:
# - comment QMAKE-line
# - comment last lines from wget-things
# Then, with this flake:
#  nix develop -c zsh
#  ./paketoi-Linux-qt6.sh
# The compilation should succeeds and after that the sw should work
#  ./build-linux-qt6/kitsas
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs = { self, nixpkgs }:
  let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in {
    devShells.x86_64-linux.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        # cmake
        # gdb
        qt6.qtbase
        qt6.full
        # qtcreator

        # this is for the shellhook portion
        qt6.wrapQtAppsHook
        # makeWrapper
        bashInteractive # without this, the shell feels odd..

        # 
        # qtwayland
        kdePackages.qtwayland
        # qt5compat
        kdePackages.qt5compat
        # qtsvg
        kdePackages.qtsvg
        libzip
        poppler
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
