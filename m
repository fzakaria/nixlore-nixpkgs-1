From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.linuxPackages_testing
Date: Wed, 11 Jun 2025 22:25:05 +0000
Message-ID: <415981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415981
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- unstable-small (25.11)

### Steps to reproduce

See the nixos-desktop configuration of https://github.com/codebam/nixos on commit 0ba5be0dd02243214998d3c3d0869102173f3e3d

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/d1x19c4ahamjxrligg31597hdsmbylan-linux-6.16-rc1-modules-shrunk.drv' failed with exit code 1;
       last 25 log lines:
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/scsi/scsi_mod.ko.xz
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/usb/storage/usb-storage.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/usb/storage/uas.ko.xz
       > root module: sd_mod
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/scsi/scsi_common.ko.xz
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/scsi/scsi_mod.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/drivers/scsi/sd_mod.ko.xz
       > root module: bcachefs
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/raid6/raid6_pq.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/crypto/xor.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/lz4/lz4_compress.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/lz4/lz4hc_compress.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/arch/x86/lib/crypto/poly1305-x86_64.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/crypto/libpoly1305.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/crypto/libchacha.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/arch/x86/lib/crypto/chacha-x86_64.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/fs/bcachefs/bcachefs.ko.xz
       > root module: sha256
       >   builtin dependency: sha256
       > root module: chacha20
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/lib/crypto/libchacha.ko.xz
       >   dependency already copied: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/arch/x86/lib/crypto/chacha-x86_64.ko.xz
       >   copying dependency: /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1/kernel/crypto/chacha.ko.xz
       > root module: poly1305
       > modprobe: FATAL: Module poly1305 not found in directory /nix/store/m1r20xbk65nip85iz0b8lrsn005kyzmj-linux-6.16-rc1-modules/lib/modules/6.16.0-rc1
       For full logs, run 'nix log /nix/store/d1x19c4ahamjxrligg31597hdsmbylan-linux-6.16-rc1-modules-shrunk.drv'.
error: 1 dependencies of derivation '/nix/store/zdx5hxr2789hlzhln9h0gnaapycbvq17-initrd-linux-6.16-rc1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krnzhasdsjgjhg5i2wrgdydvjwaqyiwj-boot.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bfvrg4347kgww0z3phyfcw53sr3q555b-nixos-system-nixos-desktop-25.11.20250611.3156024.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250610.03b4f20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250610-797c6d4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dq87vh93nq4ykmyb5901vqjq6wfrlpx4-lix-2.94.0-dev-pre20250610-797c6d4/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/brs21g2i3fc16gkdiyw8rgh08iqzwpaf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415981
