From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odin lang raylib is broken
Date: Mon, 06 Jan 2025 08:06:52 +0000
Message-ID: <348498.c2572515451@nixpkgs.nixlore.dev>
In-Reply-To: <348498@nixpkgs.nixlore.dev>
References: <348498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348498#issuecomment-2572515451
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be done in order to let Odin find all needed libraries. This is the flake i use with `nix develop`.
```
{
 inputs = {
   nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
 };

 outputs = {
   nixpkgs
 , ...
 }:

let
  inherit (pkgs)
   mkShell;

  inherit (pkgs.lib)
   makeLibraryPath;

  pkgs = import nixpkgs {
    system = "x86_64-linux";
  };
in {
   devShells.x86_64-linux.default = mkShell {
     buildInputs = with pkgs; [
       libGL
       xorg.libX11
     ];

     LD_LIBRARY_PATH = with pkgs; "$LD_LIBRARY_PATH:${
        makeLibraryPath [
         libGL
         xorg.libX11
        ]
     }";
   };
 };
}
```

For other issues relating to Odin and RayLib, see #338972.
