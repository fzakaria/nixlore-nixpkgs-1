From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/k3s: add `registries` option
Date: Wed, 28 Feb 2024 07:36:02 +0000
Message-ID: <292023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds the parameter `config.services.k3s.registries`, through which one can configure [private registries](https://docs.k3s.io/installation/private-registry) or [distributed image mirroring](https://docs.k3s.io/installation/registry-mirror).

I wasn't sure about adding this to `nixos/tests/k3s`, because the test uses [one image](https://github.com/NixOS/nixpkgs/blob/7eb1e9bf0a8e2ce3f553e61c8c7b4a5afcd40d9c/nixos/tests/k3s/multi-node.nix#L7-L12) that's [loaded individually to each node](https://github.com/NixOS/nixpkgs/blob/7eb1e9bf0a8e2ce3f553e61c8c7b4a5afcd40d9c/nixos/tests/k3s/multi-node.nix#L150-L152). My [testing at home](https://git.sr.ht/~goorzhel/nixos/commit/0e2eaf05051dd9cfafc5c0486e59cb816b4d68ef) proved successful, though:
```
❯ nixos-version --configuration-revision
0e2eaf05051dd9cfafc5c0486e59cb816b4d68ef
❯ git log --oneline | head -1
0e2eaf0 Modularize k3s registry
❯ cat /etc/rancher/k3s/registries.yaml
mirrors:
  docker.io: {}
  gcr.io: {}
  ghcr.io: {}
  quay.io: {}
  registry.k8s.io: {}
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
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292023
base-commit: 0002b1eddfd4c3aba038c947c6f7f23c270871d0
