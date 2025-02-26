From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Wed, 26 Feb 2025 22:30:56 +0000
Message-ID: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few changes in addition to the straightforward version bump:

- Update the src url handling to cope with release candidate version strings. This makes no difference for the actual releases, but made testing the release candidates as they came out easier.
- Fix git-send-email-honor-PATH.patch to work after the upstream change in <https://github.com/gitster/git/commit/1f010d6bdf756129db13d1367c888aa4153f6d87>.
- Use make flags in the `postBuild` and `postInstall` hooks in a way that's consistent with how the flags are handled in the main stdenv build phase. This is necessary because the inconsistent handling of `PERL_PATH` flags was causing build failures in this release.
- Swap out zlib for the newly supported and faster zlib-ng. This adds about 176kiB to the closure size.

Release notes: https://github.com/git/git/blob/v2.49.0/Documentation/RelNotes/2.49.0.adoc

## Things done

- Built:
  - x86_64-linux
    - [x] `git`
    - [x] `git.passthru.tests`
    - [x] `gitMinimal`
    - [x] `gitMinimal.passthru.tests`
    - [x] `gitFull`
    - [x] `gitFull.passthru.tests`
    - [x] `gitSVN`
    - [x] `gitSVN.passthru.tests`
    - [x] `nixosTests.gitdaemon`
    - [x] `tests.fetchgit`
  - aarch64-linux
    - [x] `git`
    - [ ] `git.passthru.tests`
    - [x] `gitMinimal`
    - [ ] `gitMinimal.passthru.tests`
    - [ ] `gitFull`
    - [ ] `gitFull.passthru.tests`
    - [x] `gitSVN`
    - [ ] `gitSVN.passthru.tests`
    - [ ] `nixosTests.gitdaemon`
    - [x] `tests.fetchgit`
  - [ ] x86_64-darwin (I don't have access to a test system)
  - [ ] aarch64-darwin (I don't have access to a test system)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] ~(Package updates) Added a release notes entry if the change is major or breaking~ _no major or breaking changes_
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385402
base-commit: 89c4cdde6bb2d9147eecd0d5daa573542592f307
