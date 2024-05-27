From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] qemu: add user space emulator only variant
Date: Mon, 27 May 2024 03:47:04 +0000
Message-ID: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds a variant of qemu that builds in pkgsStatic. The goal is using it as a binfmt interpreter that works across mount namespaces (e.g. enabling `docker run --platform …`).

This PR takes out only the changes to `pkgs/` from #300070, which itself is a fix and resubmission of #160802. Additionally, it makes the following changes:
* Stop referring to `pkgsStatic`
* Rename `qemu-user-static` to `qemu-user`
* Stop depending on texinfo when not building docs, which avoids running into #295608, thus avoiding the dependency on #299623
* (rebase on master, fixing a simple merge conflict)

You can convince yourself that this works by starting a VM
```bash
nix run -vL --expr 'let
  nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/d57f30155eb628f27f12d24c3e1fd6a30ee7fee7";
  sys = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      "${nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix"
      (
        { pkgs, ... }:
        {
          services.getty.autologinUser = "root";
          virtualisation.docker.enable = true;
          virtualisation.graphics = false;
          boot.binfmt.emulatedSystems = ["aarch64-linux"];
          boot.binfmt.registrations.aarch64-linux = {
            interpreter = "${pkgs.pkgsStatic.qemu-user}/bin/qemu-aarch64";
            wrapInterpreterInShell = false;
            fixBinary = true;
            openBinary = true; # debatable, see https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2237347334
            matchCredentials = true;
            preserveArgvZero = true;
          };
        }
      )
    ];
  };
in sys.config.system.build.vm'
```
and then running
```bash
docker run --rm --platform linux/arm64  alpine uname -m
```
inside of it. (`docker run` as a demonstration. The real benefit is being able to build multi-platform docker images on one host.)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314998
base-commit: e43dc12efa8fa47dc4efb1e52f579c321dfd7e66
