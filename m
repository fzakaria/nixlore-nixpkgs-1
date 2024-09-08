From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hspec-discover-2.7.10
Date: Sun, 08 Sep 2024 11:46:36 +0000
Message-ID: <340320.c2336654782@nixpkgs.nixlore.dev>
In-Reply-To: <340320@nixpkgs.nixlore.dev>
References: <340320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340320#issuecomment-2336654782
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal `flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };
  outputs = inputs @ {self, ...}: let
    pkgs = import inputs.nixpkgs {
      system = "x86_64-linux";
    };
  in {
    devShells = {
      "x86_64-linux" = {
        default = pkgs.mkShell {
          packages = with pkgs; [
            haskell.packages.ghcjs.ghcjs-base
          ];
        };
      };
    };
  };
}
```

`$ nix flake metadata`:
```console
Resolved URL:  git+file:///run/media/tom/Data/Code/typescript/skeleton-nodejs?dir=test
Locked URL:    git+file:///run/media/tom/Data/Code/typescript/skeleton-nodejs?dir=test
Path:          /nix/store/vpv1lybkk9wzcxih4ps2cwii1y7bdd9h-source
Revision:      3ffba97ce9a07df4b48c33d6e3718c1c473b00ed-dirty
Last modified: 2024-09-08 11:37:48
Inputs:
└───nixpkgs: github:nixos/nixpkgs/9bb1e7571aadf31ddb4af77fc64b2d59580f9a39
```

How do I get a build log for a derivation that hangs in the build phase?
