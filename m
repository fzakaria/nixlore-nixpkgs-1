From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Tue, 27 May 2025 09:52:49 +0000
Message-ID: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://github.com/microsoft/TypeScript/releases/tag/v5.8.3

This PR aims to supersedes the broken updating build by bot, closes #398716

Honestly, I'm not entirely sure why calling `lkg` is needed to fix the missing files in this version.

However, we've found and addressed two main problems in this update:

* Missing `lib/node_modules/typescript/lib`: This was fixed by adding `npx hereby lkg` in the build phase.
* Wrong version displayed after fixing the build: A patch was added as a temporary workaround for this.

Since these fixes required some specific updates in recent versions, and because this package seems to be orphaned, I've temporarily added myself as a maintainer. I'm happy to step aside if another maintainer wants to take over.

Dependent packages built almost successfully, except for `ags_1`. `imgbrd-grabber` doesn't seem related to this update.
```console
> hydra-check imgbrd-grabber
Build Status for nixpkgs.imgbrd-grabber.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.imgbrd-grabber.x86_64-linux
✖ (Failed)  imgbrd-grabber-7.13.0  2025-05-16  https://hydra.nixos.org/build/297160382
✖ (Failed)  imgbrd-grabber-7.13.0  2025-05-06  https://hydra.nixos.org/build/296165176
✖ (Failed)  imgbrd-grabber-7.13.0  2025-04-24  https://hydra.nixos.org/build/295227542
✖ (Failed)  imgbrd-grabber-7.13.0  2025-04-16  https://hydra.nixos.org/build/294992685
✔           imgbrd-grabber-7.13.0  2025-03-22  https://hydra.nixos.org/build/293017190
✔           imgbrd-grabber-7.13.0  2025-03-17  https://hydra.nixos.org/build/292800459
✔           imgbrd-grabber-7.13.0  2025-03-13  https://hydra.nixos.org/build/292314457
✔           imgbrd-grabber-7.13.0  2025-03-06  https://hydra.nixos.org/build/291880843
✔           imgbrd-grabber-7.12.2  2025-02-23  https://hydra.nixos.org/build/290631944
✔           imgbrd-grabber-7.12.2  2025-02-07  https://hydra.nixos.org/build/287751084
```
@foo-dogsquared @johnrtitor Should we also adjust `ags_1` for this tsc? It appears that `args_2` was added, and the current 1.8.0 seems to be the last release for that package.
```
       > FAILED: src/tsc-output
       > /nix/store/pygkiiqbnzfhpbikgmd4rl4y18q7hskc-typescript-5.8.3/bin/tsc --outDir /build/source/build/tsc-out
       > ../src/service/greetd.ts(105,44): error TS2769: No overload matches this call.
       >   The last overload gave the following error.
       >     Argument of type 'ArrayBufferLike | number[]' is not assignable to parameter of type 'ArrayBuffer | ArrayLike<number>'.
       >       Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer | ArrayLike<number>'.
       >         Type 'SharedArrayBuffer' is not assignable to type 'ArrayBuffer'.
       >           Types of property '[Symbol.toStringTag]' are incompatible.
       >             Type '"SharedArrayBuffer"' is not assignable to type '"ArrayBuffer"'.
       > ninja: build stopped: subcommand failed.
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411350
base-commit: 641789d5890bd80bf5595bcc9ac11317735a43b8
