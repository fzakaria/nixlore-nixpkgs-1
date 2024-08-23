From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Fri, 23 Aug 2024 13:59:14 +0000
Message-ID: <336784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes the `fetchYarnDeps` function used for packaging [yarn](https://yarnpkg.com/)-based projects by ensuring that each individual dependency is only fetched once.

I ran into an issue while trying to package https://github.com/linkeddata/dokieli, which has a `yarn.lock` file with two entries resolving to the same `github.com` URL:
```
"green-turtle@git://github.com/bergos/green-turtle.git#master", "green-turtle@https://github.com/csarven/green-turtle#master":
  version "1.4.0"
  resolved "https://github.com/csarven/green-turtle#081ae1c39591e7502ac5f9c121253e18122d2a71"
```
Since `fetchYarnDeps` internally uses `nix-prefetch-git` in order to fetch GitHub dependencies, the same `nix-prefetch-git` command was run twice, resulting in the following error:
```log
[...]
downloading https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.2.11.tgz
downloading https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.2.11.tgz
downloading https://github.com/csarven/green-turtle
downloading https://github.com/csarven/green-turtle
downloading https://registry.yarnpkg.com/has-bigints/-/has-bigints-1.0.2.tgz
downloading https://registry.yarnpkg.com/has-bigints/-/has-bigints-1.0.2.tgz
downloading https://registry.yarnpkg.com/has-flag/-/has-flag-3.0.0.tgz
Error: Command failed: nix-prefetch-git --out csarven_green_turtle.tmp --url https://github.com/csarven/green-turtle --rev 081ae1c39591e7502ac5f9c121253e18122d2a71 --builder
fatal: cannot copy '/nix/store/p45c31p2qhwjy4vf60v2d2mw9bvvpb67-git-2.45.2/share/git-core/templates/hooks/commit-msg.sample' to '/nix/store/9nyg6qj21776n21jvrcww9q0bi22bwxh-offline/csarven_green_turtle.tmp/.git/hooks/commit-msg.sample': File exists

    at genericNodeError (node:internal/errors:984:15)
    at wrappedFn (node:internal/errors:538:14)
    at ChildProcess.exithandler (node:child_process:422:12)
    at ChildProcess.emit (node:events:519:28)
    at maybeClose (node:internal/child_process:1105:16)
    at Socket.<anonymous> (node:internal/child_process:457:11)
    at Socket.emit (node:events:519:28)
    at Pipe.<anonymous> (node:net:338:12) {
  code: 128,
  killed: false,
  signal: null,
  cmd: 'nix-prefetch-git --out csarven_green_turtle.tmp --url https://github.com/csarven/green-turtle --rev 081ae1c39591e7502ac5f9c121253e18122d2a71 --builder',
  stdout: '',
  stderr: "fatal: cannot copy '/nix/store/p45c31p2qhwjy4vf60v2d2mw9bvvpb67-git-2.45.2/share/git-core/templates/hooks/commit-msg.sample' to '/nix/store/9nyg6qj21776n21jvrcww9q0bi22bwxh-offline/csarven_green_turtle.tmp/.git/hooks/commit-msg.sample': File exists\n"
}
```
For reference about my packaging attempt and the issue:
- broken state, using default nixpkgs: `nix build github:feathecutie/dokieli-flake/broken` (https://github.com/feathecutie/dokieli-flake/tree/broken)
- working state, using my nixpkgs fork: `nix build github:feathecutie/dokieli-flake` (https://github.com/feathecutie/dokieli-flake/tree/main)

I'm unsure if this is the right level to fix this at, since this issue seems to occur in every situation where `nix-prefetch-git` is simply run twice, so it might make more sense to fix `nix-prefetch-git` instead of fixing `fetchYarnDeps`.

However, even disregarding the `nix-prefetch-git` issue, this change removes unnecessary duplicate work, so I feel like it would still be reasonable to implement this.

I would appreciate some feedback on this because I have never contributed to such an integral part of nixpkgs before and I'm not sure how to properly test that this change has no unwanted side effects.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/336784
base-commit: b5d0681604d2acd74818561bd2f5585bfad7087d
