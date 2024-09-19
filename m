From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-modules
Date: Thu, 19 Sep 2024 05:51:26 +0000
Message-ID: <339507.c2360035081@nixpkgs.nixlore.dev>
In-Reply-To: <339507@nixpkgs.nixlore.dev>
References: <339507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339507#issuecomment-2360035081
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I override the attributes of [vmware-modules](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/vmware/default.nix)

I did it this way but it never works:

```nix
{
  description = "This bird's flake";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    # nixpkgs.url = "nixpkgs/nixos-unstable-small";
    rust-overlay.url = "github:oxalica/rust-overlay";
    # nixos-cosmic = {
    #   url = "github:lilyinstarlight/nixos-cosmic";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

  };

  outputs =
    inputs@{ self
    , nixpkgs
    , rust-overlay
      # , nixos-cosmic
    , ...
    }:
    let
      lib = nixpkgs.lib;
      overlays = [
        (final: prev:
          {
            linuxPackages.vmware = prev.linuxPackages.vmware.overrideAttrs
              (old: {
                src = prev.fetchFromGithub {
                  owner = "nan0desu";
                  repo = "vmware-host-modules ";
                  rev = "b489870663afa6bb60277a42a6390c032c63d0fa";
                  hash = "";
                };
                version = "tmp/workstation-17.5.2-k6.9-sharishth";
              });
          })
      ];
      pkgs = import nixpkgs { inherit overlays; };
    in

    {
      nixosConfigurations = {
        AtomicBird = lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./configuration.nix
            ({ pkgs, ... }: {
              nixpkgs.overlays = [ rust-overlay.overlays.default ];
              environment.systemPackages = [
                pkgs.rust-bin.stable.latest.default
                pkgs.rust-analyzer
                pkgs.rustup
              ];
            })
            # {
            #   nix.settings = {
            #     substituters = [ "https://cosmic.cachix.org/" ];
            #     trusted-public-keys = [ "cosmic.cachix.org-1:Dya9IyXD4xdBehWjrkPv6rtxpmMdRel02smYzA85dPE=" ];
            #   };
            # }
            # nixos-cosmic.nixosModules.default
          ];
        };
      };
    };
}
```
