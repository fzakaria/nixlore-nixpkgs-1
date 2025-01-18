From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lldap-cli: 0-unstable-2024-02-24 -> 0-unstable-2024-11-11
Date: Sat, 18 Jan 2025 23:27:12 +0000
Message-ID: <374905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374905
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick smoke check:
```bash
$ nix-build -A pkgs.lldap-cli
this derivation will be built:
  /nix/store/zy0ixjrflb94kvsbrkl97817pj9y3d46-lldap-cli-0-unstable-2024-11-11.drv
building '/nix/store/zy0ixjrflb94kvsbrkl97817pj9y3d46-lldap-cli-0-unstable-2024-11-11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lq9y7rmkp0x1g51jr1hs10wbhc78i0qw-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11
checking for references to /build/ in /nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11...
patching script interpreter paths in /nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11
/nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11/bin/.lldap-cli-wrapped: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11/bin
/nix/store/m69yq15chb53pcajbvdz1z4j5jjnagql-lldap-cli-0-unstable-2024-11-11

$ ./result/bin/lldap-cli --help
LLDAP-CLI(1)

NAME
  lldap-cli - 'lldap' Administration & Configuration CLI

...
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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/374905
base-commit: c368baa7a8941863503102113ff9f938976fc395
