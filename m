From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [Backport release-24.11] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Tue, 25 Mar 2025 03:30:34 +0000
Message-ID: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main goal with this PR is backporting #391710, but I've hit two roadblocks.

1. The newer version needs the [`libnoise`](https://github.com/NixOS/nixpkgs/blob/4ed5ef36b99a169c1c0a138090217a9973f9be36/pkgs/by-name/li/libnoise/package.nix) package, which is currently not on the release branch.
    - I'm tempted to just backport it too, since:
        - Apparently only Orca Slicer uses it for now
        - `libnoise` seems to be a rather stable project, just the repo where we are getting the sources is not versioned "properly"
    - Another alternative (which is probably the best one long-term) is using the same fork that Orca Slicer is currently using, which can be found [here](https://github.com/SoftFever/Orca-deps-libnoise)

2. The `master` branch seems to be using GCC 14 by default while the `release-24.11` is using GCC 13, which does not have the `-Wno-error=template-id-cdtor` flag that was added to the `orca-slicer` package [here](https://github.com/eduhoribe/nixpkgs/commit/81b6f7c1c4ed893c23ba35148771f5bbd4672bfa#diff-d9a7ca343f93bf153a5d0f5502cdcbd1458ed9301eac7f047bfb78eb82ad698eR143)
    - The fix seems to be rather straight forward, just add the flag if the compiler is GCC 14+, just like Orca Slicer does [here](https://github.com/SoftFever/OrcaSlicer/pull/7710/files#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR305-R308), but I'm not sure if this change needs to go to the `master` branch too, and if so, what would be the proper way of doing it. `master` first then cherry-pick on the release branch like usual?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/392957
base-commit: 8f3cf34b8d2e2caf4ae5ee1d1fddc1baab4c5964
