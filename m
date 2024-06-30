From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2023.08.18-8 -> 2023.11.17-17
Date: Sun, 30 Jun 2024 08:56:22 +0000
Message-ID: <268129.c2198487343@nixpkgs.nixlore.dev>
In-Reply-To: <268129@nixpkgs.nixlore.dev>
References: <268129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268129#issuecomment-2198487343
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this commit completely broke the map rendering. Depending on the driver you get a segmentation fault, black screen, or black screen with a single-colored wedge.
The only Mesa driver that somehow manages to render the map without crashing is softpipe.

It took me a while to figure this out because I had to bisect Nixpkgs including the OpenGL drivers with [nixGL](https://github.com/nix-community/nixGL):
```nix
let 
  pkgs = import /home/rnhmjoj/src/nixpkgs { };
  nixgl = pkgs.callPackage ./nixGL.nix { enable32bits = false; };
  omaps = pkgs.organicmaps;
in
  pkgs.writeShellScript "test" ''
    ${nixgl.nixGLIntel}/bin/nixGLIntel ${omaps}/bin/OMaps
  ''
```
Result:
```
   $ git bisect bad
   30f3d0d98fe5012316f80643ee8a09f9295bb053 is the first bad commit
   commit 30f3d0d98fe5012316f80643ee8a09f9295bb053
   Author: Francesco Gazzetta <fgaz@fgaz.me>
   Date:   Fri Nov 17 16:50:38 2023 +0100
   
       organicmaps: 2023.08.18-8 -> 2023.11.17-17
       
       Release: https://github.com/organicmaps/organicmaps/releases/tag/2023.11.17-17-android
   
    pkgs/applications/misc/organicmaps/default.nix | 6 ++++--
    1 file changed, 4 insertions(+), 2 deletions(-)
```
I'm now bisecting the upstream repository: 2023.09.22-27 is bad already and I guess https://github.com/organicmaps/organicmaps/commit/1adbb8b59434ef4c82580db00af8abcf75646bdc maybe the cause.
