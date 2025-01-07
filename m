From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pnpm_10: init at 10.0.0
Date: Tue, 07 Jan 2025 15:27:51 +0000
Message-ID: <371832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371832
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/pnpm/pnpm/releases/tag/v10.0.0

Since the store and lockfile format has changed, we can't use `pnpm_10` for packages previously using the latest `pnpm`. Therefore I pinned packages' `pnpm` to `pnpm_9`.

### TODO

- [x] read through the release notes and see if we can improve on the current infrastructure
    > Store version bumped to v10.

	> Upgraded @yarnpkg/extensions to v2.0.3. This may alter your lockfile.

	`pnpm.fetchDeps` hashes will change, as expected from a new major release

	> Lifecycle scripts of dependencies are not executed during installation by default

	In the pnpm tools already use `--ignore-scripts` where possible, this may affect packages

	Overall there doesn't seem to be any new features for us

- [x] bump default pnpm to pnpm_10 (packages using `pnpm` are now pinned to `pnpm_9`)
- [x] ~~update release notes (we can skip this if we stick to pinning old `pnpm` packages to `pnpm_9`)~~
- [x] figure out error: "Cannot install with "frozen-lockfile" because pnpm-lock.yaml is absent"
  - removing `--force` from the `pnpm install` command will say "Lockfile /build/source/pnpm-lock.yaml not compatible with current pnpm"
  - needs testing with a pnpm 10 compatible project
    - `pnpm config set store-dir my-store && pnpm install` installs deps to `my-store` on v9, but installs to default location in v10, but this only happens if there are no node_modules/dist folders
    - **solution**: have a pnpm 10 compatible project with no existing generated store
- [x] find all PRs that are using the `pnpm` package and warn them that it's being changed from `pnpm_9` to `pnpm_10`to avoid breakages (after this is merged)
  there are 15 such PRs (last updated: 2024-01-15)```
	195231
	265771
	317162
	326238
	329349
	350065
	350645
	353814
	355762
	358582
	359016
	366043
	369278
	369554
    372249
	```
### How should we deal with soon EOL pnpm 8? (followup PR)

With a new major release and pnpm_8 being [EOL](https://endoflife.date/pnpm) in about 4 months, I think we should try to bump pnpm version in packages.

How much we should wait before starting to bump?
- wait a few days: at least this to give pnpm some time to stabilize, just in case if a major issue is found that would require changing the hashes or similar
- wait ~3 months: hopefully we can migrate more packages to pnpm 10 by this time, however we shouldn't leave it to the last minute, because if we can't finish it in time for whatever reason, EOL eval warnings can be frustrating to users; it may also lead to less hash changes overall, breaking less PRs

I'd start it ~1-2 months depending on how many PRs are touching pnpm versions, what do you think @Scrumplex?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/371832
base-commit: db64119f6f592930a0b33d7cce811c07a2df46fd
