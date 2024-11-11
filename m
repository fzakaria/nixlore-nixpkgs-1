From: "martiege" <martiege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncall: mark as broken
Date: Mon, 11 Nov 2024 07:12:19 +0000
Message-ID: <319519.c2467397782@nixpkgs.nixlore.dev>
In-Reply-To: <319519@nixpkgs.nixlore.dev>
References: <319519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319519#issuecomment-2467397782
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone  who want to use syncall, it is pretty simple to get to work with poetry2nix. 

For flakes, add inputs: 

```nix
    poetry2nix = {
      url = "github:nix-community/poetry2nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };

    syncall-src = {
      url = "github:bergercookie/syncall/v1.8.8";
      flake = false;
    };
```

Then:

```nix
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;

      syncall-poetry = { poetry2nix, lib }: poetry2nix.mkPoetryApplication {
        projectDir = syncall-src;

        overrides = poetry2nix.overrides.withDefaults (final: super:
          lib.mapAttrs
            (attr: systems: super.${attr}.overridePythonAttrs
              (old: {
                nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ map (a: final.${a}) systems;
              }))
            {
              pyright = [ "setuptools" ];
              check-jsonschema = [ "setuptools" ];
              taskw-ng = [ "poetry-dynamic-versioning" ];
            }
        );
      };

      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          poetry2nix.overlays.default
          (final: prev: {
            syncall = final.callPackage syncall-poetry { };
          })
        ];
      };
```

Don't know if this can be used to fix this package, but it at least fixes syncall locally.
