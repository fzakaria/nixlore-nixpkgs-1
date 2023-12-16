From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Sat, 16 Dec 2023 02:21:56 +0000
Message-ID: <274591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

After https://github.com/NixOS/nixpkgs/pull/272395 extended the `nixpkgs-check-by-name` tool to have gradual migration checking, aka [ratchet checks](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test/nixpkgs-check-by-name#ratchet-checks), this PR now enables them by passing the `--base` flag to the tool.

Furthermore, this is a really good opportunity to make the CI check runnable locally, solving https://github.com/NixOS/nixpkgs/issues/266931 as well as possible, replacing https://github.com/NixOS/nixpkgs/pull/266937.
Fundamentally it's impossible to make it fully reproducible because the base branch fetching/merging can't happen in the same way, but this PR makes everything be shared that can be shared between CI and the local run.

It's not perfect, but better than nothing.

## Things done

- [x] Tested in CI: https://github.com/tweag/nixpkgs/pull/81
- [x] Tested locally:
  ```
  $ ./pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh by-name-reproducible https://github.com/tweag/nixpkgs.git
  Using HEAD commit cf06cb1cd4cf0f0e92fa3bd3ce894c1255fae8a1
  Creating Git worktree for the HEAD commit in /tmp/tmp.osLpsrjqvl/merged.. Done
  Fetching base branch by-name-reproducible to compare against.. cc0fe3b4b9f268e53fd0c1ce706f91a8d6af1373
  Creating Git worktree for the base branch in /tmp/tmp.osLpsrjqvl/base.. Done
  Merging base branch into the HEAD commit in /tmp/tmp.osLpsrjqvl/merged.. cf06cb1cd4cf0f0e92fa3bd3ce894c1255fae8a1
  Determining the channel to use for PR base branch by-name-reproducible.. nixos-unstable
  Fetching latest version of channel nixos-unstable.. /nix/store/k87dn8r5rr9nsa297my0h3z02hx62mnq-source
  Git revision of channel nixos-unstable is 91a00709aebb3602f172a0bf47ba1ef013e34835
  Fetching the prebuilt version of nixpkgs-check-by-name.. /nix/store/381kv4kh7sx2a43w8vcbqcy67msvyfzq-nixpkgs-check-by-name
  Running nixpkgs-check-by-name..
  pkgs.vcpkg-tool: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/vc/vcpkg-tool/package.nix { ... }` with a non-empty second argument.
  Validation failed, see above errors
  Cleaning up.. Done
  ```
- [x] Updated contributor docs and code comments
- [x] Clean commit history

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/274591
base-commit: 56dea89a3688452ce9eaddd36b9a8b1250f749e4
