From: "lasse16" <lasse16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Radius
Date: Wed, 26 Jun 2024 11:10:38 +0000
Message-ID: <322623.c2191432158@nixpkgs.nixlore.dev>
In-Reply-To: <322623@nixpkgs.nixlore.dev>
References: <322623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322623#issuecomment-2191432158
X-GitHub-Login: lasse16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to do it myself, and managed to get the main cli tool built with this flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-24.05";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = import nixpkgs {system = "x86_64-linux";};
  in {
    packages.x86_64-linux.radius-cli = pkgs.buildGoModule rec {
      pname = "rad";
      version = "0.35.0";

      src = pkgs.fetchFromGitHub {
        owner = "radius-project";
        repo = "radius";
        rev = "v${version}";
        hash = "sha256-prFEeGmbd88t4wLIDpz42DCLAl6/xxgSvPatnKc9+Zs=";
      };
      vendorHash = "sha256-do8ea+TB6DpqAicaruIXdJC/hklhlDVwRwNEcKObxBs=";
      CGO_ENABLED = 0;
      excludedPackages = ["test/"];
      doCheck = false;
    };
    packages.x86_64-linux.default = self.packages.x86_64-linux.radius-cli;
  };
}
``` 

but the main challenge comes from the forked `biceps compiler` they use.
It can normally be downloaded and installed with `rad bicep download` which downloads the tool but the compiler fails on nix with `failed executing "~/.rad/bin/rad-bicep --version": fork/exec ~/.rad/bin/rad-bicep: no such file or directory)`

The `bicep compiler` is [here](https://github.com/radius-project/bicep) and it's a `c#` project.
That compiler is per default installed into the radius config dir which is `~/.rad/bin`.
