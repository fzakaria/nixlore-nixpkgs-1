From: "shriv" <shriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{sf, terra, vapour}: fix builds on darwin
Date: Fri, 08 Nov 2024 05:40:30 +0000
Message-ID: <344498.c2463806642@nixpkgs.nixlore.dev>
In-Reply-To: <344498@nixpkgs.nixlore.dev>
References: <344498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344498#issuecomment-2463806642
X-GitHub-Login: shriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b-rodrigues This error occurs on darwin for packages that depend on `lwgeom`. So far, I see it for `stplanr` and `tmap`. i can build `sf` and `terra` just fine after your fixes 👍 

```
error: builder for '/nix/store/xx9vvypn3yqqzzli9khqr2p775p4ifgs-r-lwgeom-0.2-14.drv' failed with exit code 1;
       last 10 log lines:
       > configure: using proj.h.
       > Package libtiff-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libtiff-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libtiff-4', required by 'proj', not found
       > configure: PROJ: 9.5.0
       > checking PROJ: checking whether linking against PROJ works:... no
       > configure: error: libproj not found in standard or given locations.
       > ERROR: configuration failed for package ‘lwgeom’
       > * removing ‘/nix/store/n2s1ih6zx5dljqqzagdancxs99lyki0k-r-lwgeom-0.2-14/library/lwgeom’
       For full logs, run 'nix log /nix/store/xx9vvypn3yqqzzli9khqr2p775p4ifgs-r-lwgeom-0.2-14.drv'.
error: 1 dependencies of derivation '/nix/store/l3lzs10jgq6z80gpqisagcxhp1pvqv34-r-tmaptools-3.1-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7yprav96017jxyfi2rqkj0c4vbrravld-r-tmap-3.3-4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f6xvns2l99vy2gvs8jzr646z2yimmgsq-R-4.4.1-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/byx5v73vzkbw4pl3bifvdizzsn8q12k4-nix-shell-env.drv' failed to build
```

Flake error when running `nix develop`
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:

  flake-utils.lib.eachDefaultSystem (system:
    let
	allow-unfree = pkg: builtins.elem (nixpkgs.lib.getName pkg) [ "positron-bin" ];
	pkgs = import nixpkgs { inherit system;
							config.allowUnfreePredicate = allow-unfree;
							};
	R-dev = pkgs.rWrapper.override {
        packages = with pkgs.rPackages; [
          tmap
        ];
      };
    in {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          R-dev
        ];
      };
    });
}
```
