From: "Ivorforce" <Ivorforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Multiple python versions collision
Date: Wed, 01 Jan 2025 16:42:02 +0000
Message-ID: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997
X-GitHub-Login: Ivorforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add both `pkgs.python39` and `pkgs.python312` to a build environment (`home-manager` for me).

## Build log

Build Log
```
 ❯ home-manager switch
these 7 derivations will be built:
  /nix/store/jki9vc79c4w5idzbv2xiridnc9a1r26s-home-manager-fonts.drv
  /nix/store/q6604bxwmz1vak7bm9cjkm2kgyhmvxil-hm_LibraryFonts.homemanagerfontsversion.drv
  /nix/store/sac8mfyaj2km5bnpzvv9ix23w5ssc9ma-home-manager-path.drv
  /nix/store/jpz14djbykj73h6lgs3v8xqxb7vvjc9f-activation-script.drv
  /nix/store/z28v3cvf6fhprs639wxhlsrhv7yljnl7-home-manager-applications.drv
  /nix/store/kdkl5in81kw44d916456q7n77l2318gv-home-manager-files.drv
  /nix/store/nc2ibnnfs55namiymcgh5n6h3d9x25i2-home-manager-generation.drv
building '/nix/store/sac8mfyaj2km5bnpzvv9ix23w5ssc9ma-home-manager-path.drv'...
error: collision between `/nix/store/arl5jbh31jvg7xgbfmyvhrdzwi90f79h-python3-3.9.20/bin/idle' and `/nix/store/037bk67acx9nzl93g3py8nbahn6y1z1r-python3-3.12.6/bin/idle'
error: builder for '/nix/store/sac8mfyaj2km5bnpzvv9ix23w5ssc9ma-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/arl5jbh31jvg7xgbfmyvhrdzwi90f79h-python3-3.9.20/bin/idle' and `/nix/store/037bk67acx9nzl93g3py8nbahn6y1z1r-python3-3.12.6/bin/idle'
       For full logs, run 'nix-store -l /nix/store/sac8mfyaj2km5bnpzvv9ix23w5ssc9ma-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/nc2ibnnfs55namiymcgh5n6h3d9x25i2-home-manager-generation.drv' failed to build
```
## Additional context

I need to have multiple python versions installed system-wide at once, because of build configurations of projects.
I used to use `pyenv` but I would like to switch to nix to install the python versions.

## Metadata
```
 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/lukas/.nix-defexpr/channels/nixpkgs
```
## Notify maintainers

@hexa
@natsukium

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369997
