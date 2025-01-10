From: "sidcha" <sidcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espup installed rust toolchains unusable: Could not start dynamically linked executable
Date: Fri, 10 Jan 2025 13:37:16 +0000
Message-ID: <372653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372653
X-GitHub-Login: sidcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm trying to setup rust toolchain for ESP32 development on a nixos machine. After installing the toolchain with `espup`, `cargo build` fails with "Could not start dynamically linked executable".

## Steps To Reproduce

Steps to reproduce the behavior:

```sh
$ nix-shell -p espup
$ espup install # this downloads rust.tar.xz each time for some reason?
$ source ~/export-esp.sh
$ ~/.cargo/bin/esp-generate --chip=esp32 hello-world # make some selections in the UI
$ cd hello-word
$ cargo build
Could not start dynamically linked executable: /home/sidcha/.rustup/toolchains/esp/bin/cargo
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

## Expected behavior

espup installed toolchain is usable

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.05 (Uakari), 24.05.5438.5966581aa04b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

CC: @knightpp @beeb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372653
