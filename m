From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: fails to register boot loader on nixos-unstable
Date: Sun, 25 May 2025 00:12:23 +0000
Message-ID: <410673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410673
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nixos-unstable 063f43 breaks Limine boot loader preventing access to Limine at all for some configurations. In particular, the nix diff-closures is suspicious. See particularly the unit-* empty closures that arise on the broken `broken-limine` build.

I have provided a nixos configuration which can reproduce this behavior in a VM. The `main` branch represents a working rev while the `broken-limine` branch represents a broken rev. I have also provided a diff-closure which may be of interest.

Some important information may be that systemd initrd is used and plymouth is also used.

EDIT: Plymouth and systemd initrd were not important. As found in [#410687](https://github.com/NixOS/nixpkgs/pull/410687), the problem was the install script.

### Steps to reproduce

1. Clone https://github.com/joshprk/flake
2. Create VM for main branch and reset hard to rev 1656775 for working nixos before nixpkgs update for `coffee` host
4. Create VM for `broken-limine` branch for working nixos after nixpkgs update for `coffee` host

Note: to remove secrets from build, simply delete the entire secrets/ folder and go to home/user.nix and delete the single `hashedPasswordFile`. It should then be buildable for everyone
### Expected behaviour

Boot loader should be registered

### Screenshots

_No response_

### Relevant log output

```console
# diff closure from broken build (broken-limine) to working build (main)
aws-sdk-cpp: -1089.5 KiB
bind: 9.20.9 → 9.20.8
chroot-realpath: ∅ → 0.1.0, +509.0 KiB
graphics: -12.1 KiB
initrd: +43.6 KiB
initrd-linux: 6.14.8 → 6.14.7
kitty: 0.42.1 → 0.42.0
limine: 9.3.2 → 9.3.1
linux: 6.14.8, 6.14.8-modules → 6.14.7, 6.14.7-modules
mesa: 25.1.1 → 25.0.6, -18105.9 KiB
nixos-configuration-reference: -8.3 KiB
nixos-manual: -29.7 KiB
nixos-system-coffee: 25.11.20250523.063f43f → 25.11.20250520.2795c50
nvidia-open: 6.14.8-575.51.02 → 6.14.7-575.51.02
nvidia-x11: 575.51.02-6.14.8, 575.51.02-6.14.8_fish → 575.51.02-6.14.7, 575.51.02-6.14.7_fish
sbctl: 0.16 → ∅, -9222.3 KiB
source: -202.7 KiB
unit-create-needed-for-boot-dirs.service: ∅ → ε
unit-initrd-find-nixos-closure.service: ∅ → ε
unit-initrd-nixos-activation.service: ∅ → ε
unit-initrd-parse-etc.service: ∅ → ε
unit-initrd-switch-root.service: ∅ → ε
unit-initrd.target: ∅ → ε
unit-panic-on-fail.service: ∅ → ε
unit-plymouth-switch-root-initramfs.service: ∅ → ε
unit-plymouth-switch-root.service: ∅ → ε
unit-script-create-needed-for-boot-dirs: ∅ → ε
unit-script-initrd-find-nixos-closure: ∅ → ε
unit-script-initrd-nixos-activation: ∅ → ε
unit-script-plymouth-start-pre: ∅ → ε
unit-sysroot-run.mount: ∅ → ε
unit-systemd-tmpfiles-setup-sysroot.service: ∅ → ε
wireplumber: 0.5.10 → 0.5.8, -44.6 KiB
x86_energy_perf_policy: 6.12.30 → 6.12.29
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers

@johnrtitor @lzcunt @phip1611 @Prince213 @programmerlexi @surfaceflinger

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410673
