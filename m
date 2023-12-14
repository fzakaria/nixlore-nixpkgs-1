From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newlib failed to cross-compile with pkgsCross.armv7l-hf-multiplatform
Date: Thu, 14 Dec 2023 17:30:40 +0000
Message-ID: <274265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274265
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.newlib`

### Build log
```
       > make[4]: Circular arm/nano.specs <- arm/nano.specs dependency dropped.
       > GEN      arm/nano.specs
       > cp: missing destination file operand after 'arm/nano.specs'
       > Try 'cp --help' for more information.
       > make[4]: *** [Makefile:4504: arm/nano.specs] Error 1
       > make[4]: Leaving directory '/build/newlib-4.3.0.20230120/armv7l-unknown-linux-gnueabihf/libgloss'
```
### Additional context

Makefile trace:
```
Makefile:4503  @CONFIG_ARM_TRUE@arm/%.specs: arm/$(ARM_OBJTYPE)%.specs
Makefile:4504  @CONFIG_ARM_TRUE@	$(AM_V_GEN)cp $< $@
```
The same issue with:
```
nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.newlibCross
nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.newlib-nano
nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.newlib-nanoCross
```
Related issue: https://github.com/NixOS/nixpkgs/issues/188817

### Notify maintainers
@Ericson2314 @matthewbauer @Artturin

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.05 (Stoat), 23.05.4172.bd1cde45c778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(user): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
 ```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274265
