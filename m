From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: using cuda-maintainers cache in a flake
Date: Sun, 29 Sep 2024 18:25:18 +0000
Message-ID: <343816.c2381453087@nixpkgs.nixlore.dev>
In-Reply-To: <343816@nixpkgs.nixlore.dev>
References: <343816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343816#issuecomment-2381453087
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @SamueleFacenda, switching my cache to the nix-community hydra instance worked.
For posterity, here are the relevant steps. The nix flake:

```nix
{
  description = "Torch cuda flake using nix-community cachix";

  nixConfig = {
    extra-substituters = [ "https://nix-community.cachix.org" ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  outputs =
    { self, nixpkgs }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
        config.cudaSupport = true;
      };
    in
    {
      devShell.x86_64-linux =
        with pkgs;
        mkShell {
          venvDir = "./.venv";
          buildInputs = [
            (pkgs.python3.withPackages (
              ps: with ps; [ torch ]
            ))
            pkgs.virtualenv
            pkgs.python3Packages.venvShellHook
          ];
          postVenvCreation = ''
            unset SOURCE_DATE_EPOCH
          '';
        };
    };
}
```
and one should set the `nixpkgs` input via:
```
nix flake lock --override-input nixpkgs github:NixOS/nixpkgs/$HASH
```
where $HASH is the used revision for the `nixpkgs` input in the hydra build (which can be seen [here](https://hydra.nix-community.org/eval/71410#tabs-inputs))
