From: "paolobrasolin" <paolobrasolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when calling `l3build save <test-file>` or `l3build doc`, "can't locate TeXLive/TLUtils.pm"
Date: Tue, 31 Dec 2024 16:17:07 +0000
Message-ID: <352194.c2566568114@nixpkgs.nixlore.dev>
In-Reply-To: <352194@nixpkgs.nixlore.dev>
References: <352194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352194#issuecomment-2566568114
X-GitHub-Login: paolobrasolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround for this issue is a wrapper around `l3build` which simply sets `TEXMF`; here's a minimal working flake I use to `nix develop` into a shell with a working `l3build-wrapped` command:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        texlive = pkgs.texlive.combine {inherit (pkgs.texlive) scheme-basic l3build;};
        l3build-wrapped = pkgs.writeShellScriptBin "l3build-wrapped" ''
          # NOTE: the trailing slash in TEXMF is required
          TEXMF="${texlive}/" ${texlive}/bin/l3build "$@"
        '';
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            texlive
            l3build-wrapped
          ];
        };
      }
    );
}
```

Setting `TEXMF` in a shell hook also works:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        texlive = pkgs.texlive.combine {inherit (pkgs.texlive) scheme-basic l3build;};
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            texlive
          ];
          shellHook = ''
            export TEXMF="${texlive}/"
          '';
        };
      }
    );
}
```
