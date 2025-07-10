From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LiveISO Fails to Boot
Date: Thu, 10 Jul 2025 20:32:33 +0000
Message-ID: <420851.c3058971699@nixpkgs.nixlore.dev>
In-Reply-To: <420851@nixpkgs.nixlore.dev>
References: <420851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420851#issuecomment-3058971699
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After dozens of rebuilds, and USB flashes, and boot attempts. I achieved booting with minimal ISO changes. (I probably could have done it faster if I was more knowledgeable in flake or specialization syntax).

The 3 key factors to make this machine boot were: 

1. Use unstable (25.05 could not boot)
2. Include AMD microcode
3. Use the latest Linux kernel

Now I have a flake.nix and flake.lock that will boot the machine.

```
# flake.nix
{
#  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.e = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, modulesPath, ... }: {
          imports = [
            (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
            ({ pkgs, ... }: {
              hardware.cpu.amd.updateMicrocode = true;
              boot.kernelPackages = pkgs.linuxPackages_latest;
            })
          ];
#          isoImage.squashfsCompression = "zstd -Xcompression-level 9";
        })
      ];
    };
  };
}

# flake.lock
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1751792365,
        "narHash": "sha256-J1kI6oAj25IG4EdVlg2hQz8NZTBNYvIS0l4wpr9KcUo=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1fd8bada0b6117e6c7eb54aad5813023eed37ccb",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
