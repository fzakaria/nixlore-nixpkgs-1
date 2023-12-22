From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_29: init at 1.29.0
Date: Fri, 22 Dec 2023 14:57:58 +0000
Message-ID: <276067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276067
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR initializes the k3s series with a version 1.29 branch, starting with 1.29.0. The 1.29 line will be EOL in 02/2025. Current version matrix now being:

| version | EOL |
| ---------- | ------------ |
| 1.24      | 07/2023  |
| 1.25      | 10/2023  |
| 1.26      | 02/2024  |
| 1.27      | 06/2024  |
| 1.28      | 10/2024  |
| 1.29      | 02/2025  |

Update script was used to generate all the SHAs for the new 1_29 package.

nixpkgs-review rev HEAD
```
1 package added:
k3s_1_29 (init at 1.29.0+k3s1)

1 package built:
k3s_1_29
```
Also ran single and multi-node tests via the commands below with no apparent failures:
```
nix build '.#k3s_1_29.tests.single-node'
nix build '.#k3s_1_29.tests.multi-node'
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - nix build '.#k3s_1_29.tests.single-node'
  - nix build '.#k3s_1_29.tests.multi-node'
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276067
base-commit: 7b7b4967d43eb281bc995f1debcc20911fa222e8
