From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Draft/Dev: protonmail-desktop - electron-forge based source-build
Date: Thu, 21 Mar 2024 20:34:41 +0000
Message-ID: <297822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297822
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
```
proton-mail> [STARTED] Preparing to package application
proton-mail>   electron-forge:project-resolver searching for project in: /build/pmd-source-1.0.2/deps/proton-mail +0ms
proton-mail>   electron-forge:project-resolver package.json with forge dependency found in /build/pmd-source-1.0.2/deps/proton-mail/package.json +1ms
proton-mail> Failed to load: /build/pmd-source-1.0.2/deps/proton-mail/forge.config.ts
proton-mail> [FAILED] Electron failed to install correctly, please delete node_modules/electron and try installing again
proton-mail>
proton-mail> An unhandled rejection has occurred inside Forge:
proton-mail> Error: Electron failed to install correctly, please delete node_modules/electron and try installing again
proton-mail> at getElectronPath (/build/pmd-source-1.0.2/node_modules/electron/index.js:17:11)
proton-mail>     at Object.<anonymous> (/build/pmd-source-1.0.2/node_modules/electron/index.js:21:18)
proton-mail>     at Module._compile (node:internal/modules/cjs/loader:1369:14)
proton-mail>     at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
proton-mail>     at Object.require.extensions.<computed> [as .js] (/nix/store/p5m37ass6r1ra9qbvx6i12mr5hgv4qqj-proton-mail-modules-1.0.2/deps/proton-mail/node_modules/ts-node/src/index.ts:1608:43)
proton-mail>     at Module.load (node:internal/modules/cjs/loader:1206:32)
proton-mail>     at Function.Module._load (node:internal/modules/cjs/loader:1022:12)
proton-mail>     at Module.require (node:internal/modules/cjs/loader:1231:19)
proton-mail>     at require (node:internal/modules/helpers:179:18)
proton-mail>     at Object.<anonymous> (/build/pmd-source-1.0.2/deps/proton-mail/src/utils/config.ts:1:1)
proton-mail>     at Module._compile (node:internal/modules/cjs/loader:1369:14)
proton-mail>     at Module.m._compile (/nix/store/p5m37ass6r1ra9qbvx6i12mr5hgv4qqj-proton-mail-modules-1.0.2/deps/proton-mail/node_modules/ts-node/src/index.ts:1618:23)
proton-mail>     at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
proton-mail>     at Object.require.extensions.<computed> [as .ts] (/nix/store/p5m37ass6r1ra9qbvx6i12mr5hgv4qqj-proton-mail-modules-1.0.2/deps/proton-mail/node_modules/ts-node/src/index.ts:1621:12)
proton-mail>     at Module.load (node:internal/modules/cjs/loader:1206:32)
proton-mail>     at Function.Module._load (node:internal/modules/cjs/loader:1022:12)
proton-mail> error Command failed with exit code 1.
proton-mail> info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error: builder for '/nix/store/cs924hq91d8nfa4fpxjygc8digxdnxf6-proton-mail-1.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >     at require (node:internal/modules/helpers:179:18)
       >     at Object.<anonymous> (/build/pmd-source-1.0.2/deps/proton-mail/src/utils/config.ts:1:1)
       >     at Module._compile (node:internal/modules/cjs/loader:1369:14)
       >     at Module.m._compile (/nix/store/p5m37ass6r1ra9qbvx6i12mr5hgv4qqj-proton-mail-modules-1.0.2/deps/proton-mail/node_modules/ts-node/src/index.ts:1618:23)
       >     at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
       >     at Object.require.extensions.<computed> [as .ts] (/nix/store/p5m37ass6r1ra9qbvx6i12mr5hgv4qqj-proton-mail-modules-1.0.2/deps/proton-mail/node_modules/ts-node/src/index.ts:1621:12)
       >     at Module.load (node:internal/modules/cjs/loader:1206:32)
       >     at Function.Module._load (node:internal/modules/cjs/loader:1022:12)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297822
base-commit: 3bea02fa06b3e56f68d98ad3ecb71fe634c45027
