From: "tyxieblub" <tyxieblub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gmime 3.2.14 on aarch64-darwin
Date: Tue, 14 May 2024 08:57:39 +0000
Message-ID: <311606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311606
X-GitHub-Login: tyxieblub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

`3.nix` being [this file](https://github.com/NixOS/nixpkgs/blob/212c61802ab40db1d3a859898ac16bc224ff735b/pkgs/development/libraries/gmime/3.nix) on all 3 cases.
```bash
~ $ nix-channel --list
nixos https://nixos.org/channels/nixos-23.11
nixos-unstable https://nixos.org/channels/nixos-unstable
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```
1. building gmime 3.2.14 on darwin-aarch64 fails with `nixos-unstable` or `nixpkgs` but works on `nixos-23.11`
2. `nix-build --option sandbox true -E 'with import <nixpkgs> {}; callPackage ./3.nix {}'` : fails
3. `nix-build --option sandbox true -E 'with import <nixos-unstable> {}; callPackage ./3.nix {}'`: fails
4. `nix-build --option sandbox true -E 'with import <nixos> {}; callPackage ./3.nix {}'`:  works
### Build log

Working build gives the following derivation:
```
/nix/store/49iz037djzl11zsc5k7d4lqg3csqxg3y-gmime-3.2.14
```
Here is the store log of the failing build: https://gist.github.com/tyxieblub/5ba4f05699dabd07223cef6944ac02cc

I don't really know how to find where the issue comes from… should I check the diffs of all its dependencies between 23.11 and nixos-unstable to find out?

### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(joris): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/joris/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311606
