From: "TinBlock50" <TinBlock50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog-control-center fails to start: NoGlutinConfigs
Date: Mon, 25 Mar 2024 19:17:41 +0000
Message-ID: <271793.c2018732771@nixpkgs.nixlore.dev>
In-Reply-To: <271793@nixpkgs.nixlore.dev>
References: <271793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271793#issuecomment-2018732771
X-GitHub-Login: TinBlock50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you not using flakes make it like this: [https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/replace-modules.section.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/replace-modules.section.md)

If you using flakes, load nixos-unstable there an add it to the inputs. Something like this:
(Not tested)
```nix
# flake.nix
{
  description = "Nixos flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-23.11";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, nixpkgs-unstable, ... }:
  
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
      pkgs = nixpkgs.legacyPackages.${system};
      unstable = import nixpkgs-unstable { inherit system; config.allowUnfree = true; };
    in {
      nixosConfigurations.nixos = lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit unstable;
        };
        modules = [
          ./configuration.nix
        ];
      };
    };
}
```
```nix
# configuration.nix
{ unstable, ...}:

{
  disabledModules = [
    "services/hardware/supergfxd.nix"
    "services/hardware/asusd.nix"
  ];

  imports = [
    <unstable/nixos/modules/services/hardware/supergfxd.nix>
    <unstable/nixos/modules/services/hardware/asusd.nix>
  ];

  services.asusd = {
    # ...
    # Enable usw
    package = pkgs.unstable.asusctl;
  };
}
```
