From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] yx: 1.0.0 -> 1.0.1
Date: Sat, 27 Jan 2024 21:59:39 +0000
Message-ID: <284344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284344
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

* Add version test
* Don't misuse pname
* Fix wrong version number
* Fix man page installation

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
```console
$ nix-build -A yx
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1

$ find /nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/bin
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/bin/yx
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/share
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/share/man
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/share/man/man1
/nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/share/man/man1/yx.1.gz

$ nix-build --attr pkgs.yx.passthru.tests
/nix/store/ag5yj0yblwmq1sm0hgpiq6n8i06vfxb7-yx-1.0.1-test-version

$ /nix/store/87gqqqrf3cbpad5jf7mrc9fg43npl31p-yx-1.0.1/bin/yx --help
Usage: yx [<options>] [<path>]
<options> :-
  -h|--help         : show this help
  -d|--doc <n>      : parse <n>th YAML document, default: 1
  -f|--file <file>  : parse YAML from <file>, default: STDIN
  -v|--version      : display version
  --                : end of command options
<path> :-
  <key>|<index> ... : path to the data to extract
<key>               : map key value
<index>             : sequence <index> number, starts with 1
```
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284344
base-commit: 3b73b4b2465f9591802382758ad3567202bdaac2
