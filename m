From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.ddcutil` should set up a working `ddcutil`
Date: Wed, 28 Feb 2024 10:38:47 +0000
Message-ID: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There seems to be [manual steps](https://discourse.nixos.org/t/how-to-enable-ddc-brightness-control-i2c-permissions/20800/18) necessary to make `ddcutil` work. [According to @ElvishJerricco](https://discourse.nixos.org/t/how-to-enable-ddc-brightness-control-i2c-permissions/20800/21) this should be solved by having a `programs.ddcutil` option which does the necessary steps rather than changing system settings when installing `pkgs.ddcutil`.

I'm uncertain whether the package should set `services.udev.packages = [pkgs.ddcutil];`, the literal string `KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"` suggested by [this post](https://discourse.nixos.org/t/how-to-enable-ddc-brightness-control-i2c-permissions/20800/15), or something else. I'm trying things out [here](https://gitlab.com/engmark/root/-/merge_requests/468/diffs).

### Steps to reproduce

1. Install `pkgs.ddcutil`
2. Run `ddcutil detect`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05pre588909.13aff9b34cc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292049
