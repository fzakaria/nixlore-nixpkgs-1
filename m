From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Sat, 07 Dec 2024 11:23:42 +0000
Message-ID: <362772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `meta.updateScript` for `shadps4` still uses the `unstableGitUpdater`, but the `rev` uses a tag reference, so automatic updates will never succeed. In case we still want to stick with the `unstableGitUpdater`, I've removed anything that expects `version` to be a nice tag reference and did a bump.

- `bloodborne.patch` doesn't apply anymore, it seems like the whole thread management got rewritten: https://github.com/shadps4-emu/shadPS4/commit/c4506da0ae0fbd218e5ec3d2dc0d94a2ea788ec2
  Haven't checked if this patch is still necessary, or if the rewrite fixed whatever necessitated it. Just assumed the latter for now
- Update checking is now opt-out, so dropped that patch & just using the appropriate option
- `av_err2str` issue got fixed, dropped `av_err2str_macro.patch`
- Rebased `laptop-controls.patch`
- Added new dependencies
- Dropped `toml11`, it was never getting used because it's too old
- Adjusted to desktop files getting moved & renamed
- Switched to GCC 14, because the codebase needs `std::sinf` & co which were bugged in previous versions: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=79700
- Added a VM test that installs & runs an example package from the [OpenOrbis](https://github.com/OpenOrbis/OpenOrbis-PS4-Toolchain) PS4 development toolchain

OpenOrbis' graphical example works:
![Bildschirmfoto_2024-12-07_12-03-42](https://github.com/user-attachments/assets/80d066fc-fe98-4961-8e5d-0ebb759bdd2e)

Though the Hello World one causes the output to flicker garbage, likely because the example doesn't do any real drawing:
![Bildschirmfoto_2024-12-07_12-14-01](https://github.com/user-attachments/assets/dae12a1e-34f0-44a2-87e0-e6f8fc3ff94e)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/362772
base-commit: e683434394b20273083b8177656ef40560ab6928
