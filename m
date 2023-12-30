From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/c2fmzq-server: allow multiple freeform settings
Date: Sat, 30 Dec 2023 20:35:27 +0000
Message-ID: <277783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277783
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes an evaluation error, that occurs when trying to specify multiple [freeform options](https://github.com/gepbird/nixpkgs/blob/5bc0439d70e4fb8da3fc84144216d922b7bc9f41/nixos/modules/services/web-apps/c2fmzq-server.nix#L38) for the settings option. Or in other words, you could only put at most one custom option into settings (any number of predefined options were fine which are `settings.address`, `settings.database` and `settings.verbose`)

Minimal config to reproduce the issue:
```nix
services.c2fmzq-server = {
  enable = true;
  passphraseFile = builtins.toFile "c2fmzq" "";
  settings = {
    allow-new-accounts = true;
    auto-approve-new-accounts = true;
  };
};
```
Error logs of the issue:
error: The option `services.c2fmzq-server.settings' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/b81nljbrg5hnh3cs7z9nd21vgkzyxj0b-source/configuration-geppc.nix':
           {
             allow-new-accounts = true;
           }
       - In `/nix/store/b81nljbrg5hnh3cs7z9nd21vgkzyxj0b-source/configuration-geppc.nix':
           {
             auto-aprove-new-accounts = true;
           }
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/277783
base-commit: dd11ba6f805822dd43d1c630f268c481235f9ccb
