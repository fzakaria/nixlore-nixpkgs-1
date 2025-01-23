From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Thu, 23 Jan 2025 16:49:39 +0000
Message-ID: <361461.c2610402141@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#issuecomment-2610402141
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally built the ISO for 6.6 and default, and confirmed nix-store.squashfs contains bcachefs stuff if `kernelPackages` is commented out. Too lazy to spin up a VM for the night though.

```nix
# nix build --show-trace .#nixosConfigurations.exampleIso.config.system.build.isoImage
{
  description = "Bcachefs enabled installation media";
  inputs.nixos.url = "github:MakiseKurisu/nixpkgs/bcachefs-base";
  outputs = { self, nixos }: {
    nixosConfigurations = {
      exampleIso = nixos.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          "${nixos}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
          ({ lib, pkgs, ... }: {
            boot.kernelPackages = pkgs.linuxPackages_6_6;
          })
        ];
      };
    };
  };
}
```
