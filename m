From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] vllm: 0.6.2 -> 0.6.4
Date: Wed, 27 Nov 2024 16:10:58 +0000
Message-ID: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the previously-broken `vllm` derivation to 0.6.4 and brings it into a functional state. Specifically I:

 * introduce needed Python dependencies (`compressed-tensors`, `mistral-common`, and `partial-json-parser`)
 * rework how target selection is handled and introduce support for the CPU backend
 * fix `vllm`'s subprocess spawn logic to ensure that `PYTHONPATH` is propagated to the child

Smoke-tested with:
```nix
let
  pkgs = import ./. {};

  cpu = pkgs.python3Packages.vllm;

  rocm = pkgs.python3Packages.vllm.override {
    torch = pkgs.python3Packages.torchWithRocm;
  };

  cuda = pkgs.python3Packages.vllm.override {
    torch = pkgs.python3Packages.torchWithCuda;
  };
in { inherit cpu rocm cuda; }
```
invoking `bin/vllm serve facebook/opt-125m --chat-template ./template.jinja` and then `bin/vllm chat`.

Currently `rocm` is broken due to `torch` but `cpu` works. `cuda` test is still running.

## Things done

- Built on platform(s)
  - [x] x86_64-linux (using the `cpu` target)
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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359609
base-commit: 12dbe9fb05edd7fd2c6d203efddb0982739eb761
