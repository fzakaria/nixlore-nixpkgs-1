From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-devedition: build failed on nixOS 24.11
Date: Sun, 13 Apr 2025 17:31:03 +0000
Message-ID: <398410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398410
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When I launch `sudo nixos-rebuild switch --show-trace --flake` I get this error : 

```
error: builder for '/nix/store/hbjmhdnjwf2ix4lxw11jpvfs317mzvrr-firefox-devedition-unwrapped-138.0b5.drv' failed with exit code 1;
       last 25 log lines:
       >  0:23.51(B checking rustc version... 1.82.0(B(B
       >  0:23.55(B checking cargo version... 1.82.0(B(B
       >  0:23.72(B checking for rust host triplet... x86_64-unknown-linux-gnu(B(B
       >  0:23.82(B checking for rust target triplet... x86_64-unknown-linux-gnu(B(B
       >  0:23.82(B checking for rustdoc... /nix/store/4g1n6m09xkfh49zcb0k6hxhzsgkmimad-rustc-wrapper-1.82.0/bin/rustdoc(B(B
       >  0:23.84(B checking for cbindgen...(B(B
       >  0:23.84(B DEBUG: trying cbindgen: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen(B(B
       >  0:23.84(B DEBUG: Executing: `/nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen --version`(B(B
       >  0:23.84(B DEBUG: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen has version 0.27.0(B(B
       >  0:23.84(B DEBUG: trying cbindgen: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen(B(B
       >  0:23.84(B DEBUG: Executing: `/nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen --version`(B(B
       >  0:23.84(B DEBUG: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen has version 0.27.0(B(B
       >  0:23.84(B DEBUG: trying cbindgen: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen(B(B
       >  0:23.84(B DEBUG: Executing: `/nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen --version`(B(B
       >  0:23.84(B DEBUG: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen has version 0.27.0(B(B
       >  0:23.84(B DEBUG: trying cbindgen: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen(B(B
       >  0:23.84(B DEBUG: Executing: `/nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen --version`(B(B
       >  0:23.84(B DEBUG: /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen has version 0.27.0(B(B
       >  0:23.84(B ERROR: cbindgen version 0.27.0 is too old. At least version 0.28.0 is required.(B(B
       >  0:23.84(B (B(B
       >  0:23.84(B Please update using 'cargo install cbindgen --force' or running(B(B
       >  0:23.84(B './mach bootstrap', after removing the existing executable located at(B(B
       >  0:23.84(B /nix/store/i0m255fxnif8zc9z4bpcr3p867i4222h-rust-cbindgen-0.27.0/bin/cbindgen.(B(B
       >  0:23.84(B (B(B
       > *** Fix above errors and then restart with "./mach build"
       For full logs, run 'nix log /nix/store/hbjmhdnjwf2ix4lxw11jpvfs317mzvrr-firefox-devedition-unwrapped-138.0b5.drv'.
error: 1 dependencies of derivation '/nix/store/30kvicchh336ck6vkx3nxb14i73l8ya4-firefox-138.0b5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xq0b6w9b62vqh44lg1m9dccsh5fixmxg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zs48nvwhxmaba519cpjkqwd6b2jjl8s3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/19p4zrffrj2c302rxgys9r4w371ac5wp-nixos-system-ThinkPadT470-24.11.20250412.26d499f.drv' failed to build
```

### Steps to reproduce

`sudo nixos-rebuild switch --show-trace --flake`

error: builder for '/nix/store/hbjmhdnjwf2ix4lxw11jpvfs317mzvrr-firefox-devedition-unwrapped-138.0b5.drv' failed with exit code 1;


### Expected behaviour

should build

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.20250406.a880f49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/y4v9q44b718p1b5rzf0njb0c7gm9xp45-source`


### Notify maintainers

@jopejoe1

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398410
