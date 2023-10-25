From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: klipper-firmware
Date: Wed, 25 Oct 2023 16:26:18 +0000
Message-ID: <263370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263370
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `klipper-firmware` builds targeting `lpc176x` boards/`lpc1769` mcu (possibly other arm MCUs) fails with `gcc-arm-embedded-12` (which is the default now).
### Build log

[log](https://gist.github.com/arachnist/b9f4f569db9b0d75147370b5bf433a50)

### Additional context

Building with gcc 11, eg. as below, works.

```console
$ nix-shell -p '(klipper-firmware.override { firmwareConfig = ./. + "/klipper-smoothie.cfg"; gcc-arm-embedded = gcc-arm-embedded-11; })'
```

### Notify maintainers

@vtuan10

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"agenix, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263370
