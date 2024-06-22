From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kubernetes: adds argument to mkCert defaulting to kubernetes group
Date: Sat, 22 Jun 2024 00:51:43 +0000
Message-ID: <321632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321632
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds an argument to the `mkCert` function. It allows to use mkCert passing as argument the group name. Previously it had the group hardcoded as nogroup.

With this PR it makes the new default to be the kubernetes group.

For reference, if this contribution is accepted the following issue should be updated: https://github.com/NixOS/nixpkgs/issues/55370

## Things done

Tested it with:
```bash
nix \
build \
--no-link \
--print-out-paths \
--override-flake \
nixpkgs \
'github:PedroRegisPOAR/nixpkgs/a5deaf9e935f716ed3200c37abc656108c21cfad' \
'nixpkgs#nixosTests.kubernetes.dns-single-node' \
'nixpkgs#nixosTests.kubernetes.dns-multi-node' \
'nixpkgs#nixosTests.kubernetes.rbac-single-node' \
'nixpkgs#nixosTests.kubernetes.rbac-multi-node'
```
Outputs:
```bash
/nix/store/rpxkyqwnwhvqsxvm2aznvdz95y5cgy5k-vm-test-run-kubernetes-dns-multinode
/nix/store/mb9ca1i70xaw52ljc03jqdpb1853m9rw-vm-test-run-kubernetes-dns-singlenode
/nix/store/ndfmpfbbkigqywni4jriv9f62ylka846-vm-test-run-kubernetes-rbac-multinode
/nix/store/8hsa36b5ig42l3ga9hskmlx8sxv5grhq-vm-test-run-kubernetes-rbac-singlenode
```
For local testing:
```bash
nix \
build \
--no-link \
--print-out-paths \
'.#nixosTests.kubernetes.dns-single-node' \
'.#nixosTests.kubernetes.dns-multi-node' \
'.#nixosTests.kubernetes.rbac-single-node' \
'.#nixosTests.kubernetes.rbac-multi-node'
```
## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/321632
base-commit: a900b10fa579be97f12ced27b69f12037f57912a
