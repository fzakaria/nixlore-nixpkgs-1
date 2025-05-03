From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] orogene: fix build
Date: Sat, 03 May 2025 13:42:35 +0000
Message-ID: <403924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403924
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix failing build https://hydra.nixos.org/build/295018377/nixlog/2
ZHF: #403336
```
   Compiling signal-hook-registry v1.4.1
error[E0282]: type annotations needed for `Box<_>`
  --> /build/orogene-0.3.34-vendor/time-0.3.29/src/format_description/parse/mod.rs:83:9
   |
83 |     let items = format_items
   |         ^^^^^
...
86 |     Ok(items.into())
   |              ---- type must be known at this point
   |
   = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`
```
```console
> hydra-check orogene
Build Status for nixpkgs.orogene.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.orogene.x86_64-linux
✖ (Failed)  orogene-0.3.34  2025-04-24  https://hydra.nixos.org/build/295018377
✖ (Failed)  orogene-0.3.34  2025-03-23  https://hydra.nixos.org/build/293043154
✖ (Failed)  orogene-0.3.34  2025-03-12  https://hydra.nixos.org/build/292339787
✖ (Failed)  orogene-0.3.34  2025-02-22  https://hydra.nixos.org/build/290656637
✖ (Failed)  orogene-0.3.34  2025-02-07  https://hydra.nixos.org/build/287714882
✖ (Failed)  orogene-0.3.34  2025-01-20  https://hydra.nixos.org/build/286001700
✖ (Failed)  orogene-0.3.34  2025-01-14  https://hydra.nixos.org/build/282679622
✖ (Failed)  orogene-0.3.34  2024-12-03  https://hydra.nixos.org/build/280736399
✖ (Failed)  orogene-0.3.34  2024-11-16  https://hydra.nixos.org/build/278262856
✖ (Failed)  orogene-0.3.34  2024-11-05  https://hydra.nixos.org/build/276590989
```
homebrew is also applying same patch https://github.com/Homebrew/homebrew-core/blob/846fde4a3375cd543b7cc8986baada044fe0aaaa/Formula/o/orogene.rb#L29-L33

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc: @figsoda

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403924
base-commit: 6b1c028bce9c89e9824cde040d6986d428296055
