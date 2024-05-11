From: "nubufi" <nubufi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Sat, 11 May 2024 10:04:42 +0000
Message-ID: <306602.c2105661091@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2105661091
X-GitHub-Login: nubufi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error when I ran ida-free. Then I installed it with nix-shell using the following shell.nix file. It solved that error but raised another one such as `ida64: symbol lookup error: ida64: undefined symbol: _ZTIN2QT7QObjectE, version Qt_5`
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  qtPackages = pkgs.libsForQt5.qt5; 
in
pkgs.mkShell {
  buildInputs = [
    pkgs.ida-free
    pkgs.gcc
    pkgs.binutils # provides ld
    pkgs.nasm
    qtPackages.qtbase
    qtPackages.qtwayland
    qtPackages.qtsvg # Adding more Qt components
    qtPackages.qtdeclarative
    qtPackages.qtx11extras
  ];

  shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [
      qtPackages.qtbase
      qtPackages.qtwayland
      qtPackages.qtsvg
      qtPackages.qtdeclarative
          qtPackages.qtx11extras
    ]}:$LD_LIBRARY_PATH;
    export QT_QPA_PLATFORM=offscreen;
 '';
}
```
