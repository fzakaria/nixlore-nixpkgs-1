From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pandas-stubs
Date: Mon, 30 Dec 2024 19:22:11 +0000
Message-ID: <369469.c2565837733@nixpkgs.nixlore.dev>
In-Reply-To: <369469@nixpkgs.nixlore.dev>
References: <369469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369469#issuecomment-2565837733
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the latest nixos unstable for this one, using a direnv and flake, I say this as I think that the nixpkgs version could be wrong that is reported in the metadata. here is teh flake.nix I am using:
```nix
{
  description = "";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    pre-commit-hooks.url = "github:cachix/git-hooks.nix";
    # dream2nix.url = "github:nix-community/dream2nix";
  };
  outputs =
    inputs@{
      flake-parts,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          formatter = pkgs.nixfmt-rfc-style;
          checks = {
            # pre-commit-check = inputs'.pre-commit-hooks.lib.run {
            pre-commit-check = inputs.pre-commit-hooks.lib.${system}.run {
              src = ./.;
              hooks = {
                nixfmt-rfc-style.enable = true;
                ruff.enable = true;
                ruff-format.enable = true;
              };
            };
          };
          devShells.default = pkgs.mkShell {
            inherit (self'.checks.pre-commit-check) shellHook;
            packages = with pkgs; [
              self'.checks.pre-commit-check.enabledPackages
              python313Packages.numpy_2
              python313Packages.pandas
              python313Packages.pandas-stubs
              python313Packages.matplotlib
              python313Packages.seaborn
              python313Packages.sympy
              python313Packages.openpyxl
              python313Packages.debugpy
              python313Packages.python-lsp-jsonrpc
              python313Packages.mypy
              python313Full
              python313Packages.pytest
              pyright
              ruff
              uv
            ];
          };
        };
    };
}
#
```
ik that uv is kind of redundant on nix was gonna remove it
