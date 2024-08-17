From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Oracle instant Client libraries
Date: Sat, 17 Aug 2024 14:52:36 +0000
Message-ID: <310876.c2294881598@nixpkgs.nixlore.dev>
In-Reply-To: <310876@nixpkgs.nixlore.dev>
References: <310876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310876#issuecomment-2294881598
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your answers! Unfortunetly I no longer have access to any linux machine to tests the changes...
https://github.com/user-attachments/assets/55df525a-b579-4555-937e-e1ddebb52773

But I honestly think that's the solution. In the end the flake would look like this:
```nix
{
  inputs = {
    naersk.url = "github:nix-community/naersk/master";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    utils,
    naersk,
  }:
    utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
          config = {allowUnfree = true;};
        };
        naersk-lib = pkgs.callPackage naersk {};
      in {
        defaultPackage = naersk-lib.buildPackage ./db_innit;
        devShell = with pkgs;
          mkShell {
            buildInputs = [
              cargo
              rustc
              rustfmt
              pre-commit
              rustPackages.clippy
            ];
            packages = [
              oracle-instantclient
            ];
            RUST_SRC_PATH = rustPlatform.rustLibSrc;
            # ORACLE_HOME = pkgs.oci-cli;
            # ORACLE_HOME = pkgs.oracle-instantclient;
            LD_LIBRARY_PATH = lib.makeLibraryPath [oracle-instantclient];
          };
      }
    );
}
```
I didn't know the packages could have a library path where all this stuff would be located! Nix sure has a lot of quirks. Where did you learn about the function `makeLibraryPath` @aca ?
