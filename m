From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Tue, 15 Jul 2025 10:46:41 +0000
Message-ID: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the combination of `postgresql.withPackages` and `postgresqlTestHook` is broken, since the hook can't find the `postgresql` binaries:
```
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?
```
This behavior as introduced by #422969, with the addition of a `dev` output. The used `buildEnv` helper doesn't run the regular `postFixupHook`, so `nix-support/propagated-build-inputs` doesn't get populated as usual by `multiple-outputs.sh`.

Fixes #425285

## Things done

Built the following packages for `x86_64-linux`:

  :x: 7 packages failed to build:

- postgresql18Packages.omnigres
- postgresql18Packages.omnigres.passthru.tests.extension
- froide
- python312Packages.froide
- python313Packages.txtai
- python312Packages.txtai
- private-gpt.passthru.tests.private-gpt

  :white_check_mark: 5 tests built:

- postgresql14Packages.omnigres.passthru.tests.extension
- postgresql16Packages.omnigres.passthru.tests.extension
- postgresql15Packages.omnigres.passthru.tests.extension
- postgresqlPackages.omnigres.passthru.tests.extension
- open-webui.passthru.tests.open-webui

  :white_check_mark: 24 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresqlPackages.omnigres
- postgresql_13_jit
- postgresql16Packages.omnigres
- postgresql_14_jit
- postgresql_15_jit
- postgresql_16_jit
- postgresql_jit
- postgresql_18_jit
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph
- python312Packages.pgvector
- python312Packages.langgraph-prebuilt
- python312Packages.llama-index-vector-stores-postgres
- open-webui
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph
- python313Packages.pgvector
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.langgraph-checkpoint-postgres
- private-gpt
- python312Packages.private-gpt
- python313Packages.private-gpt

----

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425384
base-commit: 454765d7f5e4fcdc560e2fc35e0faf3f00721774
