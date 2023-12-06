From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] paperless-ngx: don't leak checkInputs into final package
Date: Wed, 06 Dec 2023 12:36:36 +0000
Message-ID: <272463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Effective nix diff-closure on my system:
```
python3.11-PyWavelets: 1.4.1 → ∅, -9693.2 KiB
python3.11-daphne: 4.0.0 → ∅, -307.6 KiB
python3.11-execnet: 2.0.2 → ∅, -477.8 KiB
python3.11-factory-boy: 3.3.0 → ∅, -455.0 KiB
python3.11-faker: 19.6.1 → ∅, -19036.0 KiB
python3.11-imagehash: 4.3.1 → ∅, -400.8 KiB
python3.11-iniconfig: 2.0.0 → ∅, -46.3 KiB
python3.11-py: 1.11.0 → ∅, -1178.7 KiB
python3.11-pytest: 7.4.3 → ∅, -4178.4 KiB
python3.11-pytest-django: 4.5.2 → ∅, -223.4 KiB
python3.11-pytest-env: 1.0.1 → ∅, -18.8 KiB
python3.11-pytest-httpx: 0.25.0 → ∅, -105.7 KiB
python3.11-pytest-rerunfailures: 12.0 → ∅, -106.0 KiB
python3.11-pytest-xdist: 3.3.1 → ∅, -484.7 KiB
python3.11-tomli: 2.0.1 → ∅, -112.1 KiB
```
~~I have yet to test it on a deployment.~~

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
GitHub: https://github.com/NixOS/nixpkgs/pull/272463
base-commit: 6242cda67f037d2dbf761a9abefe9ba7623fd4ef
