From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/libvirtd: link Microsoft-templated OVMF files to shared folder
Date: Sun, 06 Oct 2024 16:33:26 +0000
Message-ID: <346904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346904
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes it so that OVMF files with Microsoft variables template are linked into `/run/libvirt/nix-ovmf`, like all the other `{OVMF,AAVMF}_{CODE,VARS}.fd` files. This allows libvirt to then use these files when creating virtual machines, even when the OVMF package is updated (so the `/nix/store/...` path of it changes). This in turn enables easily creating libvirt virtual machines with Secure Boot enabled and Microsoft keys already added.

Example config:
```nix
{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      runAsRoot = false;
      swtpm.enable = true;  # requirement for Win11

      ovmf.packages = [
        (pkgs.OVMFFull.override {
          secureBoot = true;
          msVarsTemplate = true;
          tpmSupport = true;  # requirement for Win11
        }).fd

        (pkgs.pkgsCross.aarch64-multiplatform.OVMF.override {
          secureBoot = true;
          msVarsTemplate = true;
          tpmSupport = true;  # requirement for Win11
        }).fd
      ];
    };
  };

  programs.virt-manager.enable = true;
}
```
In virt-manager, it will show up like this when creating a new VM:

![image](https://github.com/user-attachments/assets/aa106d64-c52e-4727-a75f-964840934b42)

## Things done

- Tested making a new virtual machine with the Microsoft OVMF firmware, ensuring it starts up with Secure Boot enabled by default.
- Tested switching an existing VM to this firmware, ensuring it then switches to use Secure Boot.
- Tested that existing virtual machines don't break while using non-Secure Boot/Microsoft version of firmware.

---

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346904
base-commit: 2aa5b5d837e7cabe4c6632c27f8b005465539f08
