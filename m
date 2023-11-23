From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-23.11] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 04:08:24 +0000
Message-ID: <269367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269367
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a backport of #267335

## Description of changes

I encountered the following error when starting a VM with GPU on Azure and I cannot use CUDA because `nvidia_uvm` kernel module is not properly loaded.
```
$ sudo journalctl -u systemd-modules-load
```
```
...
Nov 13 22:33:04 devserver-fast systemd-modules-load[500]: Failed to insert module 'nvidia_uvm': No such device
...
```
The VM image is built from NixOS modules at https://github.com/Preemo-Inc/nix-ml-ops/tree/7ab892a/nixos-modules

The reason why I encounter the error is that the GPU device was not yet available when `systemd-modules-load` was trying to load `nvidia_uvm`.

This PR fixes the error by lazily loading `nvidia_uvm`, making it be triggered via [softdep](https://git.kernel.org/pub/scm/utils/kernel/kmod/kmod.git/tree/man/modprobe.d.xml#n184) after the `nvidia` kernel module is loaded. I can now use CUDA with the help of the PR, according to my manual test.

I believe this PR is safe because NVIDIA's official modprobe configuration includes the same line

https://github.com/NVIDIA/yum-packaging-nvidia-kmod-common/blob/68e8158621c320f6e209cb570311e7cde333f715/nvidia.conf#L13

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269367
base-commit: 8e3adbd6c61f2150180cd35ef7e8e3ea481d594f
