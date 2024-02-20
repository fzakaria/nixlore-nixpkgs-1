From: "kowale" <kowale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colmapWithCuda: build failure
Date: Tue, 20 Feb 2024 13:16:28 +0000
Message-ID: <275113.c1954196347@nixpkgs.nixlore.dev>
In-Reply-To: <275113@nixpkgs.nixlore.dev>
References: <275113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275113#issuecomment-1954196347
X-GitHub-Login: kowale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that's definitely more elegant. I ran it for GCC11 (which is still required by Colmap), it didn't rebuild as much and I didn't need the test patches.

```nix
{ pkgs, ... }:

let

    # https://github.com/NixOS/nixpkgs/issues/275113
    colmap = pkgs.colmap.override { mkDerivation = pkgs.cudaPackages_11.backendStdenv.mkDerivation; };
in

    colmap.overrideAttrs (final: prev: rec {

        version = "3.9.1";

        src = pkgs.fetchFromGitHub {
            owner = "colmap";
            repo = "colmap";
            rev = version;
            hash = "sha256-Xb4JOttCMERwPYs5DyGKHw+f9Wik1/rdJQKbgVuygH8=";
        };

        buildInputs = with pkgs; prev.buildInputs ++ [
            flann
            cgal
            gmp
            mpfr
            xorg.libSM
        ];

        nativeBuildInputs = with pkgs; prev.nativeBuildInputs ++ [
            qt5.wrapQtAppsHook
        ];

        # https://github.com/colmap/colmap/issues/1940
        cmakeFlags =
            [
                "-DCUDA_ENABLED=ON"
                "-DCMAKE_CUDA_ARCHITECTURES=86"
            ];
    })
```

I will read into contributing policy and try to make a PR sometime soon. Do you have any suggestions on cudaCapabilities? I couldn't find this config used anywhere (just the default in `cuda-modules/flags.nix`), but it seems like it should not be hardcoded right?
