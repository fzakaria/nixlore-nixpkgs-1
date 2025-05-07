From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 07:42:07 +0000
Message-ID: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-target of #404715 against staging.

This adds support for rootless systemd-nspawn containers on NixOS by doing a few things:
- Changing the `linuxManualConfig` builder by unconditionally emitting a `vmlinux` ELF in the `dev` output, not just when `CONFIG_MODULES=y` (also removing an IFD requirement for that).
- Adding BTF information for the systemd package's BPF programs, which are a prerequisite for `nsresourced` and `mountfsd`. This is achieved by building a minimal custom kernel, generating a `vmlinux.h` file from that, and consuming that in systemd. This does not create a strong dependency between the systemd package and a specific kernel version, as
the header file is only used for initial compilation, and BPF symbols are being relocated at runtime later on using BPF CO-RE.
- Adding toggles for the `systemd-{nsresourced,mountfsd}` binaries in the systemd package. These are passed-through, to be consumed by the NixOS module.
- Conditionally enabling the aforementioned units in the NixOS module for systemd.

Change can be quickly verified by the following pre-change and post-change:
```sh
sudo $(nix build .#systemd.out --print-out-paths --no-link)/lib/systemd/systemd-nsresourced
```
Prior to the change, this will show:
```
Not setting up BPF subsystem, as functionality has been disabled at compile time.
```
After the change:
```
userns-restrict BPF-LSM program userns_restrict_path_chown attached.
userns-restrict BPF-LSM program userns_restrict_path_mkdir attached.
userns-restrict BPF-LSM program userns_restrict_path_mknod attached.
userns-restrict BPF-LSM program userns_restrict_path_symlink attached.
userns-restrict BPF-LSM program userns_restrict_path_link attached.
userns-restrict BPF-LSM program userns_restrict_free_user_ns attached.
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404864
base-commit: ba0abff9624b68610f8a3b3d78e5d3efe61cdc32
