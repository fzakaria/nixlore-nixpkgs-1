From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: segmentation fault 0ad
Date: Sun, 19 May 2024 05:09:30 +0000
Message-ID: <312804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312804
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I add these packages (flakes and home-manager):

```
 zeroadPackages.zeroad-data
 zeroadPackages.zeroad-unwrapped
```

Running `0ad` gives:

```
[1]    708401 segmentation fault (core dumped)  0ad
```

Details:

flake.nix
```
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
};

 homeConfigurations."biscotty" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = { inherit inputs; };
        modules = [
          ./home.nix
        ];
      };
    };
```

home.nix imports
```
{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    zeroadPackages.zeroad-data
    zeroadPackages.zeroad-unwrapped
];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312804
