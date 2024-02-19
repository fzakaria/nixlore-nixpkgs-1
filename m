From: "kowale" <kowale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colmapWithCuda: build failure
Date: Mon, 19 Feb 2024 12:31:18 +0000
Message-ID: <275113.c1952353475@nixpkgs.nixlore.dev>
In-Reply-To: <275113@nixpkgs.nixlore.dev>
References: <275113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275113#issuecomment-1952353475
X-GitHub-Login: kowale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SomeoneSerge, I fixed this on `46ae0210ce163b3cba6c7da08840c1d63de9c701` and I would like to upstream it to Nixpkgs. Before I make a PR, I wanted to ask you if you know a better way, or some examples I can take inspiration from, as what I do right now rebuilds many unrelated things. If I override only `mkDerivation`, it does build, but I get C++ ABI unknown reference errors on a few packages. I can override their stdenv, but perhaps there is an easier way? I'd love your feedback.

I have this in `lib/colmap.nix`
```nix
{ pkgs, ... }:

let
    # This builds to 100%, but throws "undefined reference" C++ ABI errors in fixup
    # The nuclear solution is to import nixpkgs with modified stdenv, which is what I do in the flake
    # TODO: override "closer" to this package to avoid big rebuilds?
    notOverridenEnough = pkgs.colmap.override { mkDerivation = pkgs.gcc10Stdenv.mkDerivation; };
in
    pkgs.colmap.overrideAttrs (final: prev: rec {

        version = "3.9.1";

        src = pkgs.fetchFromGitHub {
            owner = "colmap";
            repo = "colmap";
            rev = version;
            hash = "sha256-jlYkz12BT83vGaUABNabXH1C63f+BJxroPEZztFU884=";
        };

        buildInputs = with pkgs; prev.buildInputs ++ [
            # These fail at build (CMake configuration) time
            flann
            cgal
            gmp
            mpfr
            # This one fails at runtime, is this as portable as it can be?
            xorg.libSM
        ];

        nativeBuildInputs = with pkgs; prev.nativeBuildInputs ++ [
            qt5.wrapQtAppsHook
        ];

        cmakeFlags =
            [
                # Seems that C++14 trick is not needed anymore
                "-DCUDA_ENABLED=ON"

                # https://github.com/colmap/colmap/issues/1940
                # TODO: should it use config.cudaCapabilities instead?
                "-DCMAKE_CUDA_ARCHITECTURES=86"
            ];
    })
```
and this in `flake.nix`
```nix
{
        [...]
        
        # Some Sphinx tests timeout, this is how we turn them off
        # Ideally fix them, but this is just a documentation builder
        disableSphinxTests = final: prev: {
            pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
                (pyfinal: pyprev: {
                    sphinx = pyprev.sphinx.overridePythonAttrs (oldAttrs: {
                        disabledTests = oldAttrs.disabledTests ++ [
                            "test_anchors_ignored_for_url"
                            "test_anchors_ignored"
                            "test_check_link_response_only"
                            "test_defaults"
                        ];
                    });
                })
            ];
        };

        # Some tests timeout on this Unix user management library
        # TODO: figure out what depends on this, and remove if possible
        disableTrackerTests = final: prev: {
            tracker = prev.tracker.overrideAttrs {
                doCheck = false;
            };
        };
        
        # Colmap needs to use GCC10, but C++ has no stable ABI
        # so we must replace every single dependency with this
        # TODO: manage closer to the colmap derivation?
        pkgsWithGCC10 = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            config.cudaSupport = true;
            config.replaceStdenv = { pkgs }: pkgs.gcc10Stdenv;
            overlays = [
                disableSphinxTests
                disableTrackerTests
            ];
        };

        colmap = import ./lib/colmap.nix { pkgs = pkgsWithGCC10; };
        
        [...]
}
```
Warning: at the moment it really takes ages to rebuild ><
