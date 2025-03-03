From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] math-preview: fix by overriding nodejs from 22 to 20
Date: Mon, 03 Mar 2025 11:09:47 +0000
Message-ID: <386678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386678
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

math-preview is broken after nodejs defaults to 22 in Nixpkgs. Before the upstream fixes the problem we need to override the version of nodejs to 20.

The problem can be reproduced by:
```shell
nix run github:nixos/nixpkgs/377d4f31201782471e43c6fab41a176e6aa83408#math-preview
```
Error message:
```text
  #  /nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node[297187]: void node::fs::InternalModuleStat(const v8::FunctionCallbackInfo<v8::Value>&) at ../../src/node_file.cc:1040
  #  Assertion failed: (args.Length()) >= (2)

----- Native stack trace -----

 1: 0xe94793 node::Assert(node::AssertionInfo const&) [/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node]
 2: 0xe9d9b9  [/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node]
 3: 0x7f755fe0f5e2

----- JavaScript stack trace -----

1: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:34535
2: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:34176
3: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:34506
4: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:173374
5: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:173420
6: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:173521
7: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:258942
8: /nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:261569
9: e (/nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:262673)
10: get (/nix/store/lh11ji5d8lnadh96aab24adz2zcy7mfd-math-preview-5.1.1/lib/node_modules/math-preview/node_modules/esm/esm.js:1:262740)


zsh: IOT instruction (core dumped)  nix run
```
Test this PR by:
```shell
nix shell github:rennsax/nixpkgs/74818e25aed728d764886bfdeeecc29fa28e094d#math-preview
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386678
base-commit: 86116722fd1d966eb4e2b10687eed8879efc6a82
