From: "skyrina" <skyrina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libTAS can't start games : "Could not start dynamically linked executable"
Date: Tue, 23 Jan 2024 10:58:52 +0000
Message-ID: <282680.c1905797369@nixpkgs.nixlore.dev>
In-Reply-To: <282680@nixpkgs.nixlore.dev>
References: <282680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282680#issuecomment-1905797369
X-GitHub-Login: skyrina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello, your system does not have the required libraries to run the game
please check [this webpage](https://nix.dev/permalink/stub-ld) for instructions on how to add them to your system, or use the `steam-run` package as a wrapper for libtas
if the game ships with its own libraries, check [the libtas usage page](https://tasvideos.org/EmulatorResources/LibTAS/Usage)

for example, i was able to run Celeste by using `steam-run` and many other games (including Celeste) by adding the following lines to my `configuration.nix` file
```nix
programs.nix-ld.enable = true;

# "minimum" amount of libraries needed for most games to run without steam-run
programs.nix-ld.libraries = with pkgs; [
  # common requirement for several games
  stdenv.cc.cc.lib

  # from https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/games/steam/fhsenv.nix#L72-L79
  xorg.libXcomposite
  xorg.libXtst
  xorg.libXrandr
  xorg.libXext
  xorg.libX11
  xorg.libXfixes
  libGL
  libva

  # from https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/games/steam/fhsenv.nix#L124-L136
  fontconfig
  freetype
  xorg.libXt
  xorg.libXmu
  libogg
  libvorbis
  SDL
  SDL2_image
  glew110
  libdrm
  libidn
  tbb
  zlib
];
```
