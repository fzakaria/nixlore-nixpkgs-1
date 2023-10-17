From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sysctl: allow merging identical option definitions
Date: Tue, 17 Oct 2023 15:09:44 +0000
Message-ID: <261659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261659
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Use `mergeUniqueOption` instead of `mergeOneOption` for sysctl options, to allow multiple non-conflicting definitions to coexist.

Currently something like
```
{
  outputs = {nixpkgs, ...}: {
    nixosConfigurations.foo = nixpkgs.lib.nixosSystem {
      modules = [
        {
          boot.isContainer = true;
          system.stateVersion = "23.05";
          nixpkgs.hostPlatform = "x86_64-linux";
        }
        {boot.kernel.sysctl."net.ipv4.conf.default.forwarding" = 0;}
        {boot.kernel.sysctl."net.ipv4.conf.default.forwarding" = 0;}
      ];
    };
  };
}
```
followed by `nix build .#nixosConfigurations.foo.config.system.build.toplevel` will result in
```
       error: The option `boot.kernel.sysctl."net.ipv4.conf.default.forwarding"' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/0zyfib4lvfzj8br8rnlz3bv29r9dnp8z-source/flake.nix': 0
       - In `/nix/store/0zyfib4lvfzj8br8rnlz3bv29r9dnp8z-source/flake.nix': 0
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
I think it should not be an error to define sysctl options multiple times, as long as the values are always the same.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261659
base-commit: 8c76584a4cb0ebe07af52cc11df16ad10249f34a
