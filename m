From: "dinduck" <dinduck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A package issue about yosys with plugins yoys-synlig
Date: Sat, 06 Jul 2024 04:24:10 +0000
Message-ID: <324959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324959
X-GitHub-Login: dinduck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

env
- nixpkgs - 24.05

There i see https://github.com/NixOS/nixpkgs/tree/nixos-24.05/pkgs/development/compilers/yosys

where i use yosys.withPlugins to add synlig
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem
    (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config.allowBroken = true;
        };
      in {
        # flake contents here
        devShells = {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              openfpgaloader
              python312Packages.apycula
              (yosys.withPlugins [yosys-synlig])
              # yosys-synlig
              nextpnrWithGui
            ];
          };
        };
      }
    );
}
```
when i open yosys
![image](https://github.com/NixOS/nixpkgs/assets/120237750/bc97a5fc-ddb1-4881-ab2d-4bdf40e7cf2f)

there are 2 choice to solve it in my mind

so the tip is to make plugin's name and $outshare/plugins/<name>.so be in same

## T1
alter the `pligins`  filed in synlig.nix

i can use `plugin -i systemverilog' to load it

![image](https://github.com/NixOS/nixpkgs/assets/120237750/43d3a385-904b-4e91-a07f-09f7af6f34a3)

## T2

alter the installPhase to let it named 'synlig.so' same as plugin name
![image](https://github.com/NixOS/nixpkgs/assets/120237750/68d0284b-37bd-48c6-a0b4-a9ee6fdff9b7)

where use `plugin -i synlig` loaded

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324959
