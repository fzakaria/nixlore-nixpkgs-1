From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 14:08:17 +0000
Message-ID: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add spliit, a free and Open Source Alternative to Splitwise. A webapp to share expenses with your friends and family.
Upstream homepage: https://spliit.app/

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

Fixes https://github.com/NixOS/nixpkgs/issues/392139.

Additional Info:
- I would also like to contribute a NixOS module, for which NixOS tests could be added, that's why I added no package tests for now.
- To run the app some env vars are required and the app, I would handle this in the module
- The app can be started using `npm run start` in the result dir (should a script be added to `bin` to do this?)

Example for the required env vars:
```sh
export POSTGRES_PRISMA_URL=postgresql://postgres:your_password@localhost:5432
export POSTGRES_URL_NON_POOLING=postgresql://postgres:your_password@localhost:5432
export NEXT_PUBLIC_DEFAULT_CURRENCY_SYMBOL=""

export PRISMA_SCHEMA_ENGINE_BINARY=/nix/store/j0xs986nyyg3q8650irb86pvicxmy24i-prisma-engines-5.22.0/bin/schema-engine
export PRISMA_QUERY_ENGINE_BINARY=/nix/store/j0xs986nyyg3q8650irb86pvicxmy24i-prisma-engines-5.22.0/bin/query-engine
export PRISMA_QUERY_ENGINE_LIBRARY=/nix/store/j0xs986nyyg3q8650irb86pvicxmy24i-prisma-engines-5.22.0/lib/libquery_engine.node
```
Let me know if the module should go in the same PR as the package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394621
base-commit: 6244eaf5efa814e4e79276336873ca1252bd5a45
