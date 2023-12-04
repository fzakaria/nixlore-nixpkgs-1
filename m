From: "dcecile" <dcecile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbmate: CLI application not included
Date: Mon, 04 Dec 2023 14:59:39 +0000
Message-ID: <271962.c1838826439@nixpkgs.nixlore.dev>
In-Reply-To: <271962@nixpkgs.nixlore.dev>
References: <271962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271962#issuecomment-1838826439
X-GitHub-Login: dcecile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Sorry I forgot to try that basic repro. That works fine for me too.

It turns out this was an issue with my own flake setup.

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    dbmate.url = "path:./dbmate";
  };

  outputs = { nixpkgs, dbmate, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
        {
          devShells.default = pkgs.mkShell {
            inputsFrom = [
              dbmate.packages.${system}.default
            ];
            packages = [];
          };
        }
    );
}

# dbmate/flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
        {
          packages.default = pkgs.buildEnv {
            name = "my-dbmate";
            buildInputs = [
              pkgs.dbmate
            ];
            paths = [];
          };
        }
    );
}
```

After switching `flake.nix` to use `packages` and `dbmate/flake.nix` to use `paths`, this made `dbmate` appear on my PATH.

I'm still not sure how `buildEnv` and `mkShell` work here, or why the `task` package would be OK with the original setup. But I don't think this is an issue with `dbmate`'s packagnig.

Thank you!
