From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rxp: 1.5.0 -> 1.5.2, fix build with gcc14
Date: Sun, 30 Mar 2025 16:12:27 +0000
Message-ID: <394654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394654
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rxp: 1.5.0 -> 1.5.2

- switch `src` from debian mirror to upstream url because debian does not have 1.5.2 version
- update to 1.5.2, fixing build with gcc14
- remove clang specific flags as errors were fixed in new version

---

rxp: modernize

- replace `rec` with `finalAttrs`

---

Fixes build failure of `rxp` since `2025-01-14` (update to GCC14 in #356812):
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rxp.x86_64-linux
https://hydra.nixos.org/build/293099345

Log:
```text
catalog/resolve.c: In function 'res_ext':
catalog/resolve.c:135:20: error: implicit declaration of function 'strdup8'; did you mean 'strdup'? []
  135 |             return strdup8(entry->value);
      |                    ^~~~~~~
      |                    strdup
catalog/resolve.c:135:20: error: returning 'int' from a function with return type 'char *' makes pointer from integer without a cast []
  135 |             return strdup8(entry->value);
      |                    ^~~~~~~~~~~~~~~~~~~~~
catalog/resolve.c:232:20: error: returning 'int' from a function with return type 'char *' makes pointer from integer without a cast []
  232 |             return strdup8(entry->value);
      |                    ^~~~~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:578: resolve.lo] Error 1
make[1]: Leaving directory '/build/rxp-1.5.0'
make: *** [Makefile:248: all] Error 2
```
Tracking issue: #388196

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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394654
base-commit: ce4f3d5aa4102674192bfd1717a0a3a36d02b889
