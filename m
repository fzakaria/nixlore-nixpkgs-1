From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 21:46:17 +0000
Message-ID: <384099.c2683368242@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2683368242
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the desire for an allow-list, but it requires that we actually have code review standards to ensure that people don't incorrectly force the nix implementation to one implementation or another when they think "i want a nix", and making that also happen for external projects is a tall order.

Realistically we are going to keep having to make `pkgs.nix` lix into a year or more in the future in a third-party overlay because of other third-party code not updating their references to whatever allow-list based modern standard; but hopefully the number of people using such an overlay will go down over time. But this is again immaterial to this PR since that is third party code.

We can, in the future, have a specific alias for `nixImplementationCli` (name not final) and stop making `pkgs.nix` lix in third party code, and never ship an overlay that sets `nix = lix` in nixpkgs itself, sure, but that's unrelated to this PR, except for maybe not having to rename `nixForLinking` when we come up with however that is implemented.

Regardless of whether we have this as an "allow-list" or a "deny-list" implementation in the end, we need to have the packages that **cannot be expected to build with nix `master`** distinguished from any others, so that nix `master` can be tested by replacing `pkgs.nix`.

The way that `pkgs.nix` upgrades are treated (which I have been involved in numerous of) is that `pkgs.nix` changes, it breaks everyone who links to nix, and they go fix it in their software upstream, then do a coordinated upgrade in the `pkgs.nix` upgrade PR. We do not expect of anyone who links to nix that they support anything except stable, and I don't see this changing.

This PR is necessary either way even if lix did not exist whatsoever:

```nix
{
  inputs = {
    nix.url = "github:nixos/nix";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nix,
      nixpkgs,
    }:
    {
      packages.aarch64-darwin.default =
        let
          pkgs = import nixpkgs {
            overlays = [ nix.overlays.default ];
            system = "aarch64-darwin";
          };
        in
        pkgs.nix-du;
    };
}
```

versions:
```
repro/2025-02-24-nix-attr$ nix flake metadata     
Resolved URL:  path:/Users/jade/dev/repro/2025-02-24-nix-attr
Locked URL:    path:/Users/jade/dev/repro/2025-02-24-nix-attr?lastModified=1740519733&narHash=sha256-hzyQPWk66hupLQRDaV
6CGTSQsK79D9c1QrbNXBen2NU%3D
Path:          /nix/store/f59ngw0bqw4n5b6n178m6snsv4lh4ch8-source
Last modified: 2025-02-25 13:42:13
Inputs:
├───nix: github:nixos/nix/81834e7f0076912196560644f7e6c373f252f483
│   Last modified: 2025-02-25 11:15:06
│   ├───flake-compat: github:edolstra/flake-compat/ff81ac966bb2cae68946d5ed5fc4994f96d0ffec
│   │   Last modified: 2024-12-04 08:08:25
│   ├───flake-parts: github:hercules-ci/flake-parts/205b12d8b7cd4802fbcb8e8ef6a0f1408781a4f9
│   │   Last modified: 2024-12-04 03:43:21
│   │   └───nixpkgs-lib follows input 'nix/nixpkgs'
│   ├───git-hooks-nix: github:cachix/git-hooks.nix/aa9f40c906904ebd83da78e7f328cd8aeaeae785
│   │   Last modified: 2024-12-15 08:26:21
│   │   ├───flake-compat follows input 'nix'
│   │   ├───gitignore follows input 'nix'
│   │   ├───nixpkgs follows input 'nix/nixpkgs'
│   │   └───nixpkgs-stable follows input 'nix/nixpkgs'
│   ├───nixpkgs: github:NixOS/nixpkgs/48d12d5e70ee91fe8481378e540433a7303dbf6a
│   │   Last modified: 2024-12-16 06:39:07
│   ├───nixpkgs-23-11: github:NixOS/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446
│   │   Last modified: 2024-05-31 05:45:33
│   └───nixpkgs-regression: github:NixOS/nixpkgs/215d4d0fd80ca5163643b03a33fde804a29cc1e2
│       Last modified: 2022-01-24 11:20:45
└───nixpkgs: github:nixos/nixpkgs/0196c0175e9191c474c26ab5548db27ef5d34b05
    Last modified: 2025-02-23 19:24:50
```

run: `nix build .#` and it fails:

```
error: builder for '/nix/store/vhp1237b1pqa6s2sb88b6rh8mm8yzi5b-nix-du-1.2.1.drv' failed with exit code 101;
       last 25 log lines:
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >
       >   --- stderr
       >   thread 'main' panicked at build.rs:17:10:
       >   called `Result::unwrap()` on an `Err` value:
       >   pkg-config exited with status code 1
       >   > PKG_CONFIG_PATH=/nix/store/0wmhwb4biaw6kfmnnsvky6c64riliq08-boost-1.87.0-dev/lib/pkgconfig:/nix/store/sqcr
vz3ap9jzzjnnnzy8bnvvx0ldri93-nlohmann_json-3.11.3/share/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTE
M_CFLAGS=1 pkg-config --libs --cflags nix-main nix-main >= 2.2
       >
       >   The system library `nix-main` required by crate `nix-du` was not found.
       >   The file `nix-main.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its p
arent directory.
       >   PKG_CONFIG_PATH contains the following:
       >       - /nix/store/0wmhwb4biaw6kfmnnsvky6c64riliq08-boost-1.87.0-dev/lib/pkgconfig
       >       - /nix/store/sqcrvz3ap9jzzjnnnzy8bnvvx0ldri93-nlohmann_json-3.11.3/share/pkgconfig
       >
       >   HINT: you may need to install a package such as nix-main, nix-main-dev or nix-main-devel.
       >
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
