From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fints2ledger
Date: Sat, 29 Nov 2025 09:05:32 +0000
Message-ID: <370759.c3591492665@nixpkgs.nixlore.dev>
In-Reply-To: <370759@nixpkgs.nixlore.dev>
References: <370759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370759#issuecomment-3591492665
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you including this in your own flake? Maybe I don't understand fully how/when the flake is locked.

I think your understanding is probably fine, but I let your package follow my nixpkgs:
```nix
# condensed from my flake.nix
{
  inputs = {
    nixpkgs.url = "flake:nixpkgs/nixos-25.11";
    fints2ledger = {
      url = "github:MoritzR/fints2ledger";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      fints2ledger,
      ...
    }@inputs:
    {
      nixosConfigurations.system = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = inputs;
        modules = [
          (
            {
              config,
              lib,
              pkgs,
              ...
            }:
            {
              nixpkgs.overlays = [
                (self: super: {
                  fints2ledger = fints2ledger.packages.${super.stdenv.hostPlatform.system}.default;
                })
              ];
            }
          )
          ./configuration.nix
        ];
      };
    };
}
```

Thanks for updating your dependencies!  I updated to `'github:MoritzR/fints2ledger/4b11041fcdd80fdda08c7284246aa294fea1a86c?narHash=sha256-ECIq%2BCz0OPHedz3wiJEsgA15bKmDrD/oMZM7C8f8LFA%3D' (2025-11-29)` and now it builds. :-)
