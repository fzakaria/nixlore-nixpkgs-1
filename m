From: "q60" <q60@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: busybox
Date: Tue, 04 Mar 2025 19:35:49 +0000
Message-ID: <387079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387079
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. ensure busybox isn't already installed
2. override busybox's `enableAppletSymlinks` with `false`
3. add it to packages
4. rebuild system

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/vivlz2fv3im2n7d6wfq5h1pslaahn2y8-extra-utils.drv' failed with exit code 1;
       last 25 log lines:
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libcom_err.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libattr.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libudev.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libsystemd-shared-257.so...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libcrypto.so.3...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libdevmapper.so.1.02...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libkmod.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libcrypt.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libsystemd.so.0...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libc.so.6...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libext2fs.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libzstd.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libe2p.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libpam.so.0...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libblkid.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libaio.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libcap.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libuuid.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libdl.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libkmod.so...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libaudit.so.1...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libseccomp.so.2...
       > patching /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/lib/libm.so.6...
       > testing patched programs...
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 93: /nix/store/im5jsqzyzji3gwx08fs1lhppiwc8mvy7-extra-utils/bin/ash: No such file or directory
       For full logs, run 'nix log /nix/store/vivlz2fv3im2n7d6wfq5h1pslaahn2y8-extra-utils.drv'.
error: 1 dependencies of derivation '/nix/store/qllqg6f9ppalmpiyw9zvzc69dl98xinw-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/68wfswb4cpms735vqach9pm6yrc706jv-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mp6xv3949x768ifcg8frcjl374fhxd6z-link-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fqw532adppgicvlhzjnzqhsh0cr513dn-initrd-linux-6.12.16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w5fd1nzbgfbvb7vc12zsdn6lfca5n2ch-boot.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x545x1phhwkqydx9l9sspr5pdykb9v11-nixos-system-xeon-25.05.20250227.6313551.drv' failed to build
```

### Additional context

issue seems to be in this line - https://github.com/NixOS/nixpkgs/blob/ba487dbc9d04e0634c64e3b1f0d25839a0a68246/pkgs/os-specific/linux/busybox/default.nix#L187
i had installed busybox before on my other machine with non-flake configuration, then i added said override so i don't have symlinks for busybox applets and no failures during the build
after i basically copied the same configuration to my current machine and did a rebuild, it failed for the first time. i've tried to reproduce my first installation by installing busybox without the override and then installing with it and to no success, it failed
i need to clarify that it was the same version of busybox on both machines

### System metadata

```
fetching path input 'path:/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250129-64e33a7
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kira/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kira/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kira/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kira/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/d2b8zy55b10wwn69q4s3jsrw37yz7gmw-lix-2.93.0-dev-pre20250129-64e33a7/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`
```

### Notify maintainers

@TethysSvensson @alyssais 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387079
