From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pkgs/top-level: make package sets composable (platform override approach)
Date: Sat, 08 Feb 2025 12:24:41 +0000
Message-ID: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same goal as in #303849 and #376988, which were reverted because of breaking changes to NixOS. This time with a new approach, based on the idea in https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637936400.

This makes the changes in the main commit 1f9012beb7caf8bfef77b8b3136a8dd58755e609 embarrassingly simple.

@MattSturgeon I took the `_type = platform` and the override things we discussed in #380005 in here. Technically, this makes the two PRs independent now: This PR here should already work without yours merged, relying on: https://github.com/NixOS/nixpkgs/blob/354b12de95fe2884c6ca82a48a253c127aa5d9ac/pkgs/top-level/default.nix#L96-L100

However, by doing this, we commit to "platforms can not be compared with equality", so we should still continue with #380005.

## Things done

The tests can be run with `nix-build pkgs/test/top-level/stage.nix`.

- Built on platform(s) from `lib/systems/flake-systems.nix`:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] armv6l-linux: `attribute 'armv6l' missing` (fails the same way before this PR)
  - [x] armv7l-linux
  - [x] i686-linux
  - [x] mipsel-linux
  - [x] aarch64-darwin
  - [x] armv5tel-linux
  - [ ] powerpc64le-linux: `attribute 'powerpc64le' missing` (fails the same way before this PR)
  - [ ] riscv64-linux: `attribute 'riscv64' missing` (fails the same way before this PR)
  - [ ] x86_64-freebsd: `infinite recursion encountered` (fails the same way before this PR)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/380342
base-commit: 6b36f4d7adfffa3a10629ba13bbda1273264ca95
