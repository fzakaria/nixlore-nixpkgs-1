From: "RoyDubnium" <RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.2.8 -> 0.3.0
Date: Fri, 26 Jul 2024 16:01:04 +0000
Message-ID: <329959.c2253057173@nixpkgs.nixlore.dev>
In-Reply-To: <329959@nixpkgs.nixlore.dev>
References: <329959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329959#issuecomment-2253057173
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As redyf said, the nixpkgs-unstable branch is delayed from the other branches. If you want access to the latest version as soon as it is merged, then you can add a separate input for your system flake that follows the master branch. Then you can use that for ollama.
Example:
```
{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    nixpkgs-latest.url = "github:nixos/nixpkgs?ref=master";
  };

  outputs = inputs@{ 
  self, 
  nixpkgs,
  nixpkgs-latest,
  ...
  }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem rec {
      system = "x86_64-linux";
      specialArgs = {
        pkgs-latest = import nixpkgs-latest {
          inherit system;
          config.allowUnfree = true;
        };
      };
      modules = [
        {
          environment.systemPackages = [
            pkgs-latest.ollama # or put this in configuration.nix
          ];
        }
      	./configuration.nix
      ];
    };
  };
}
```
I'm no nix expert, this is just what I used to keep track of multiple forks and versions.
