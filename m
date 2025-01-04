From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] git: reorder and tidy build process
Date: Sat, 04 Jan 2025 16:02:18 +0000
Message-ID: <370888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing Git builds against the v2.48.0 release candidates, hit some problems, and made some fixes.

The key fix is to build the Documentation directory before building documentation for `contrib/subtree`. This is partly just good practice -- without this fix, the documentation doesn't get built until the install stage -- but it's also necessary as of v2.48.0, when `Documentation/asciidoc.conf` is required for the `contrib/subtree` documentation to build successfully, and that file is only built in the main documentation build stage.

*Edit*: The part of this PR that was critical to Git building from v2.48.0 onwards was merged as part of #372784, but the rest of the tidying is – I think – still useful. I've also now added myself as a package maintainer.

This is a big collection of small enhancements and maintainability fixes to the Git packaging code; I've lumped several commits into a single PR for ease of reviewing and merging, but I'm happy to split it into multiple PRs if that's preferable.

## Things done

- Built at commit 0d8d106434a35ed03198428f107a0819f2a146bc:
  - x86_64-linux
    - [x] `git`
    - [x] `git.passthru.tests.withInstallCheck`
    - [x] `gitMinimal`
    - [x] `gitMinimal.passthru.tests.withInstallCheck`
    - [x] `gitFull`
    - [x] `gitFull.passthru.tests.withInstallCheck`
    - [x] `gitSVN`
    - [x] `gitSVN.passthru.tests.withInstallCheck`
    - [x] `git-doc`
    - [x] `nixosTests.gitdaemon`
    - [x] `nixosTests.buildbot`
    - [x] `tests.fetchgit`
  - aarch64-linux
    - [x] `git`
    - [x] `git.passthru.tests.withInstallCheck`
    - [x] `gitMinimal`
    - [x] `gitMinimal.passthru.tests.withInstallCheck`
    - [x] `gitFull`
    - [x] `gitFull.passthru.tests.withInstallCheck`
    - [x] `gitSVN`
    - [x] `gitSVN.passthru.tests.withInstallCheck`
    - [x] `git-doc`
    - [x] `nixosTests.gitdaemon`
    - [ ] `nixosTests.buildbot` (appears to be broken prior to my fix)
    - [x] `tests.fetchgit`
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370888
base-commit: 82ff9c75332113f6791b8f729821b159d09e2cfe
