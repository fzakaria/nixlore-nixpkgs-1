From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GSEA
Date: Tue, 21 May 2024 12:48:53 +0000
Message-ID: <285787.c2122562227@nixpkgs.nixlore.dev>
In-Reply-To: <285787@nixpkgs.nixlore.dev>
References: <285787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285787#issuecomment-2122562227
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wanting to use this

1. you can do it with distrobox, with ubuntu and so run.
  I had little issue, then too it would run I guess.

2. using [nix-ld](https://github.com/Mic92/nix-ld)

Download the zip and extract it, then put this code into `shell.nix` and `nix-shell` it:
```nix
with import <nixpkgs> {};
mkShell {

  NIX_LD_LIBRARY_PATH = lib.makeLibraryPath [
    stdenv.cc.cc
    openssl
    xorg.libXext
    xorg.libX11
    xorg.libXrender
    xorg.libXtst
    xorg.libXi
    xorg.libXfont2
    freetype
    fontconfig
    # ...
  ];
  NIX_LD = lib.fileContents "${stdenv.cc}/nix-support/dynamic-linker";

  nativeBuildInputs = [ pkgs.bashInteractive ];

  buildInputs = with pkgs; [
      xorg.libXext
      fontconfig
  ];
}
```
