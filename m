From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: fix links to directories
Date: Thu, 25 Jan 2024 07:53:50 +0000
Message-ID: <283110.c1909562991@nixpkgs.nixlore.dev>
In-Reply-To: <283110@nixpkgs.nixlore.dev>
References: <283110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283110#issuecomment-1909562991
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this in staging or something

no, it would be merged into master first. see the [flow of merged pull requests](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests) section of CONTRIBUTING.md

> How do I add staging as an input using flakes and use linux-firmware from staging

since it's not in staging, you will need to use fpletz's fork

```nix
{
  inputs.nixpkgs.url = "nixpkgs/nixos-unstable";
  inputs.nixpkgs-firmware-fixed.url = "github:fpletz/nixpkgs/pkgs/compress-firmware-xz-ln-filesuffix";
  
  outputs = { nixpkgs, nixpkgs-firmware-fixed, ... }: {
    nixosConfigurations.myHost = nixpkgs.lib.nixosSystem {
      modules  = [
        ./configuration.nix
        {
          nixpkgs.overlays = [
            (_: prev: {
              inherit (nixpkgs-firmware-fixed.legacyPackages.${prev.stdenv.hostPlatform.system}) linux-firmware;
            })
          ];
        }
      ];
    };
  };
}
```

in the future i would also consider being more patient with merges, 2 days isn't that long :p
