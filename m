From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: expose CMake options new in 1.14.0
Date: Sat, 20 Jan 2024 18:19:51 +0000
Message-ID: <277390.c1902223305@nixpkgs.nixlore.dev>
In-Reply-To: <277390@nixpkgs.nixlore.dev>
References: <277390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277390#issuecomment-1902223305
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it helps a reviewer, this is a CMake option added in 1.14.0.  Here are the notes:

> TensorRT version of KataGo now has a cmake option USE_CACHE_TENSORRT_PLAN for custom compiling that can give faster startup times for TensorRT backend at the cost of some disk space (thanks to kinfkong). Do NOT use this for self-play or training, it will use excessive disk space over time and increase the cost of each new neural net. The ideal use case is using only one or a few nets for analysis/play over and over.

You can use the following flake to test this behavior on or off.

```
{
  inputs = {
    flakeUtils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };
  outputs = { self, ... } @ inputs:
    inputs.flakeUtils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        katago = with pkgs; callPackage ./katago.nix {
          cudaPackages = cudaPackages_12;
          backend = "tensorrt";
          enableTrtPlanCache = true;
        };

      in rec {
        devShells = {
          # The activation script can be used as dev-shell
          default = with pkgs; mkShell {
            nativeBuildInputs = [
              cmake
              makeWrapper
            ];
            
            buildInputs = [
              libzip
              boost
              cudaPackages_12.cudatoolkit
              cudaPackages_12.tensorrt
              mesa.drivers
              openssl
              gperftools
              xclip
            ];
          };
        };

        devShell = devShells.default;
      }
    );
}
```

With katago.nix being a file locally that contains the same information as the default.nix file edited by this PR.

However, currently TRT 8.6 is marked as broken, so you'll also need to use this flake.lock.

```
{
  "nodes": {
    "flakeUtils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1701680307,
        "narHash": "sha256-kAuep2h5ajznlPMD9rnQyffWG8EM/C73lejGofXvdM8=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "4022d587cbbfd70fe950c1e2083a02621806a725",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1701718080,
        "narHash": "sha256-6ovz0pG76dE0P170pmmZex1wWcQoeiomUZGggfH9XPs=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "2c7f3c0fb7c08a0814627611d9d7d45ab6d75335",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flakeUtils": "flakeUtils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

Note, in order to test the executable, you need a model and a configuration file.  You can find an example configuration file at https://github.com/lightvector/KataGo/blob/master/cpp/configs/gtp_example.cfg while modes are available from https://katagotraining.org/networks/kata1/
