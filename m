From: "eightysteele" <eightysteele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Tue, 25 Jun 2024 17:41:03 +0000
Message-ID: <296737.c2189591236@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2189591236
X-GitHub-Login: eightysteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is helpful--or noise!--but I just hit a similar issue with `jaxlibWithCuda` (see below for output, repro, and system info).

### Output

```bash
INFO: Analyzed 2 targets (227 packages loaded, 20572 targets configured).
INFO: Found 2 targets...
INFO: Elapsed time: 153.583s, Critical Path: 0.00s
INFO: 0 processes.
INFO: Build completed successfully, 0 total actions
buildPhase completed in 2 minutes 34 seconds
Running phase: installPhase
installPhase completed in 59 seconds
error: hash mismatch in fixed-output derivation '/nix/store/r52y4kivjn6jgwg9mf7xpsfcalc1p8j1-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-vUoAPkYKEnHkV4fw6BI0mCeuP2e8BMCJnVuZMm9LwSA=
            got:    sha256-vAF5JwpINIp4pn1tFFl5059m/8/hn2cmEia04h9hHAw=
error: 1 dependencies of derivation '/nix/store/1sz9z9zjrrr232l4nvmqf252pzb00fsq-bazel-build-jaxlib-0.4.28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mkwl4813vvmb58qdqxv37v93lbc2yb7a-python3.12-jaxlib-0.4.28.drv' failed to build
```

### Repro

```bash
eighty:λ nix-shell --pure
```

```nix
# shell.nix
let
  nixpkgs = fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/b9ea3884e9a0c08e5c408bdd22f10eff9467d82d.tar.gz";
  pkgs = import nixpkgs {
    config = { allowUnfree = true; };
    overlays = [ ];
  };
  cudaPkgs = pkgs.cudaPackages_12_2;
  pythonPkgs = pkgs.python312Packages;

in pkgs.mkShell {
  packages = with pkgs;
    [
      cudaPkgs.cudatoolkit
      pythonPkgs.jaxlibWithCuda
    ];
}
```

### System

```bash
eighty:λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-76060903-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/eighty/.nix-defexpr/channels/nixpkgs`

eighty:λ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```
