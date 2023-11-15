From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deliantra-server: use perl536; fix build
Date: Wed, 15 Nov 2023 11:59:26 +0000
Message-ID: <267659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl538 adds 'struct object' in a header causing conflicts so pin to perl536.

ZHF: #265948
https://hydra.nixos.org/build/239380145

eventhough it builds, not sure how to run correctly. got
```
./result/bin/deliantra-server
2023-11-15 11:57:24.4151 I initialising database
2023-11-15 11:57:24.4154 I cleanup cause: db_env_open(/nix/store/khakvgbvj24b1qnggxackshzh40r9sb8-deliantra-server-3.1/var/deliantra-server/db): Permission denied
2023-11-15 11:57:24.4154 D cleanup begin.
2023-11-15 11:57:24.4154 D running cleanup handlers.
2023-11-15 11:57:24.4154 D cleanup done.
2023-11-15 11:57:24.4255 E=runtime error in cfperl_cleanup: /nix/store/khakvgbvj24b1qnggxackshzh40r9sb8-deliantra-server-3.1/var/deliantra-server/pid: Permission denied at /nix/store/khakvgbvj24b1qnggxackshzh40r9sb8-deliantra-server-3.1/share/deliantra-server/cf.pm line 3901.
```
Result of `nixpkgs-review pr 267659` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- deliantra-arch
- deliantra-maps
- deliantra-server

## Description of changes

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267659
base-commit: cd08e5e1962f80c99456bcaf092e9e3cf00b270e
