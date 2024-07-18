From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Thu, 18 Jul 2024 23:14:46 +0000
Message-ID: <327653.c2237763242@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2237763242
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I don’t think you don’t need `--system armv6l-linux` for the Nix invocations above.

E.g.

flake.nix
```nix
{
  inputs = {
    nixpkgs.url = "github:tie/nixpkgs/dc174b5cb8be64c168ad29bde661d23058501161";
  };

  outputs =
    inputs:
    let
      # Tip: if you only need lib but not Nixpkgs (e.g. for Nix libraries
      # distributed as flakes), you can use lib as a standalone flake.
      # {
      #   inputs.nixpkgs-lib.url = "github:NixOS/nixpkgs/nixos-unstable?dir=lib";
      #   outputs = inputs: let inherit (inputs.nixpkgs-lib) lib; in { … };
      # }
      inherit (inputs.nixpkgs) lib;

      # Tip: use flake-parts (https://flake.parts) to make parametrizing over
      # system easier using a familiar NixOS module system.
      system = "aarch64-linux";

      pkgsForRaspberryPi = import inputs.nixpkgs {
        localSystem = {
          inherit system;
        };
        crossSystem = lib.systems.examples.raspberryPi // {
          gcc = {
            arch = "armv6kz";
            fpu = "vfpv2";
          };
        };
      };
    in
    {
      packages.${system} = lib.mapAttrs' (name: value: lib.nameValuePair ("raspberry-pi-" + name) value) (
        lib.getAttrs [
          "nodejs"
          "nodejs_18"
          "nodejs_20"
          "nodejs_22"
          "nodejs_latest"
          "nodejs-slim"
          "nodejs-slim_18"
          "nodejs-slim_20"
          "nodejs-slim_22"
          "nodejs-slim_latest"
        ] pkgsForRaspberryPi
      );
    };
}
```
```
nix build .#raspberry-pi-nodejs
```
