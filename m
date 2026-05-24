From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: fails to launch
Date: Sun, 24 May 2026 16:04:12 +0000
Message-ID: <422962.c4529264430@nixpkgs.nixlore.dev>
In-Reply-To: <422962@nixpkgs.nixlore.dev>
References: <422962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422962#issuecomment-4529264430
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is back for me in the latest nixpkgs update (5/23), but only in the rstudio provided by flakes. If I run `nix shell nixpkgs#R nixpkgs#rstudio` I can launch rstudio. If I get rstudio via a flake, it seg faults. This is an example of the flake. This has happened in the past, and has somehow just resolved itself.

```
{
  description = "A basic flake with a shell";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/25.11";
    systems.url = "github:nix-systems/default";
    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = [ pkgs.bashInteractive ];
          buildInputs = with pkgs; [
            R
            quarto
            chromium
            pandoc
            texlive.combined.scheme-full
            rstudio
            (with rPackages; [
              quarto
              tidyverse
            ])
          ];
        };
      }
    );
}
```
