From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] creek: 0.4.2 -> 0.4.3
Date: Fri, 11 Apr 2025 21:48:00 +0000
Message-ID: <398022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes include minor corrections (e.g., adding a changelog, correcting the homepage, moving a runtime dependency), update automation (via an `update.sh` script), and a package version bump. I view them as part of a single goal: updating the package to a newer version and setting up automation for future updates. However, due to my limited experience, I’m not sure if bundling them all together is the preferred approach. If you think it's better to split the PR into smaller parts, I’d be happy to do so.

Changes included:
- Moves `wayland` to `buildInputs`, as it is a runtime dependency.
- Adds `pkg-config` to `depsBuildBuild` to satisfy `strictDeps = true;`.
- Changes the dependency-management tool to [zon2nix](https://github.com/nix-community/zon2nix), which avoids unnecessary boilerplate and adheres to best practices (e.g., avoiding the `with; ...` syntax where feasible). It also generates fewer artifacts, simplifying cleanup in the `update.sh`.
- Adds `meta.changelog`
- Updates `meta.homepage` as the previous URL pointed to a repository that is neither a proper homepage nor the source of the package. The GitHub repository, in contrast, offers more relevant information such as releases and pull requests.
- Adds an `update.sh` script to automate updates.
- Updates the package from `0.4.2` to `0.4.3` ([diff](https://github.com/nmeum/creek/compare/v0.4.2...v0.4.3), [changelog](https://github.com/nmeum/creek/releases/tag/v0.4.3)).
  - Handles Zig version bump from `0.13.0` to `0.14.0`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/398022
base-commit: ce230f29645b0093ab67e95ecfacded5071e19a1
