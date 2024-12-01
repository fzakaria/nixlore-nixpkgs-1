From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] coredns: allow specifying position for externalPlugins
Date: Sun, 01 Dec 2024 16:36:27 +0000
Message-ID: <360798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new `position` attr in `externalPlugins` that allows users to control where their external plugins are placed in the `plugin.cfg` file.

Valid values are:

  - `position = "end-of-file"` (the default)
  - `position = "end-of-file"`
  - `position.before = "{other plugin}"`
  - `position.after = "{other plugin}"`

Controlling the order of the items in `plugin.cfg` is very important when installing an external plugin into CoreDNS. This is because the order of items in this file controls the order of execution and therefor priority of plugins. See [the header comment of `plugin.cfg`](https://github.com/coredns/coredns/blob/7429380b1cacebde73084ad3cb6fb676c69bd6b8/plugin.cfg#L1-L5)

Fixes #354869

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I tested my changes with the following file:

__scratch/coredns-test.nix
```nix
let
  pkgs = import ./.. {};
in
  pkgs.coredns.override {
    externalPlugins = [
      {
        name = "blocklist0";
        repo = "github.com/relekang/coredns-blocklist";
        version = "v1.12.0";
      }
      {
        name = "blocklist1";
        repo = "github.com/relekang/coredns-blocklist";
        version = "v1.12.0";
        position = "end-of-file";
      }
      {
        name = "blocklist2";
        repo = "github.com/relekang/coredns-blocklist";
        version = "v1.12.0";
        position = "start-of-file";
      }
      {
        name = "blocklist3";
        repo = "github.com/relekang/coredns-blocklist";
        version = "v1.12.0";
        position.before = "hosts";
      }
      {
        name = "blocklist4";
        repo = "github.com/relekang/coredns-blocklist";
        version = "v1.12.0";
        position.after = "hosts";
      }
      # This one generates an error to test the error case
      # {
      #   name = "blocklist4";
      #   repo = "github.com/relekang/coredns-blocklist";
      #   version = "v1.12.0";
      #   position = "bogus";
      # }
    ];
    vendorHash = "sha256-omff6rCwUqU0Kn1vozabT4xMT34B7XRpLnWCb5kNjJU=";
  }
```
I ran this with the following command and I inspected the contents of `result/plugin.cfg`
```sh
nix build -L --file __scratch/coredns-test.nix goModules
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360798
base-commit: 9c2532dbbc7a0708d935490f69b693d9c984b7e1
