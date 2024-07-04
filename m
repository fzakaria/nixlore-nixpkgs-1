From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2_ttf failing to compile C
Date: Thu, 04 Jul 2024 09:32:22 +0000
Message-ID: <296692.c2208531972@nixpkgs.nixlore.dev>
In-Reply-To: <296692@nixpkgs.nixlore.dev>
References: <296692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296692#issuecomment-2208531972
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im also running into the same error using this derivation:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "solar-sim";

  src = pkgs.fetchFromGitHub {
    owner = "ikalco";
    repo = "solar_system_sim";
    rev = "a78c873fa32c7170807f3fe27216ec1c61b021d4";
    hash = "sha256-JsQwHq80b2pZ1p1vnR3zWMwAwfrgsWo1fLprlqqE0CY=";
  };

  buildInputs = with pkgs; [
    SDL2
    SDL2_ttf
  ];
}
```
Doesnt matter whether I use `stdenv` or `gccStdenv`. If I do not include the libraries in `buildInputs` I get an error like this:
```
./src/scenes/scene.h:4:10: fatal error: SDL2/SDL.h: No such file or directory
    4 | #include <SDL2/SDL.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```
But using the derivation above the error is:
```
/nix/store/n52asici774chzq897pzdbxfb78myf3d-SDL2_ttf-2.22.0/include/SDL2/SDL_ttf.h:39:10: fatal error: SDL.h: No such file or directory
   39 | #include "SDL.h"
      |          ^~~~~~~
```
So to me it seems that the compiler has no problem finding the libraries included in the source files of the repo but somehow cannot compile `SDL2_ttf` itself. What am I missing?
