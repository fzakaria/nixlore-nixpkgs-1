From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_{qt6Packages,libsForQt5}.*:_don=E2=80=99t_propagate?= =?utf-8?q?_Darwin_version_inputs?=
Date: Sun, 03 Nov 2024 01:15:03 +0000
Message-ID: <353256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353256
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a discussion in the macOS room on Matrix, we decided that libraries propagating the SDKs for their deployment targets is a Bad Thing, as it only works down one level deep, and can result in libraries causing confusing breaking changes for their users when their minimum supported version changes. Much better to be explicit when required and avoid this kind of magic. Qt is the only library we know of that presently does this, and since Qt 6.8 is now making it propagate the macOS 12 SDK instead of the macOS 11 that will be the default come 25.05, we ought to fix that before it becomes a bigger problem. Docs updates to clarify that you shouldn’t do this will follow later.

Expected fallout: some packages that use Qt directly may need `apple-sdk_11` adding to their build inputs because of `x86_64-darwin`’s old default; probably not that many, as it would only apply for packages that use both Qt and modern macOS APIs directly. These regressions will be easy to triage during the last 24.11-pre `staging` cycle, which already contains some Darwin breaking changes of comparable magnitude. On 25.05-pre, every package will implicitly get the SDK that Qt had previously been propagating anyway. However, this is still a new breaking change being added on to that cycle, so I’m pinging @RossComputerGuy for sign‐off. Sorry about the number of late Darwin‐related breaking changes this release cycle; it’s been a rush to get the new SDK pattern in place and refined over the course of a few weeks and we really don’t want to stabilize bad practice that will come back to bite us for six months.

Drafted because I haven’t built any of this yet.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/353256
base-commit: 5ec4d4fd00d236c87cb99de908b7147ae7c53b49
