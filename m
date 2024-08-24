From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.parsedmarc: correct location of dependency management
Date: Sat, 24 Aug 2024 19:51:42 +0000
Message-ID: <337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337081
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### Background

[`parsedmarc`](https://github.com/domainaware/parsedmarc) has both a Python library and CLI. Our packaging of the library is currently broken by an unmet dependency. A [fix](https://github.com/NixOS/nixpkgs/pull/280940/commits/471a8ed428b1734b2ca95358285e8803438d2d76) was applied to the CLI, but the library remains broken.

### Proposed change

Move the fix to the library, so that both the library and CLI are usable:

| Package                      | Before                                      | After                             |
|------------------------------|---------------------------------------------|-----------------------------------|
| `python3Packages.parsedmarc` | Broken by unmet dependency                  | Fixed                             |
| `parsedmarc`                 | Fixes and uses `python3Packages.parsedmarc` | Uses `python3Packages.parsedmarc` |

### Example

Test functions
```bash
test_application() {
  nix-shell \
    --packages 'parsedmarc' \
    --run 'env --unset PYTHONPATH parsedmarc --version'
}

test_module() {
  nix-shell \
    --packages 'python3Packages.parsedmarc' \
    --run "python -c 'import parsedmarc; print(parsedmarc.email.policy.default)'"
}
```
Before:
```console
$ test_module
error: Package ‘python3.12-parsedmarc-8.12.0’ in …/pkgs/development/python-modules/parsedmarc/default.nix:103 is marked as broken, refusing to evaluate.
$ test_application
8.12.0
```
After:
```console
$ test_module
EmailPolicy()
$ test_application
8.12.0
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
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/337081
base-commit: a1a5d8812b4bb8efd8be6ff00adb3e6c7b422646
