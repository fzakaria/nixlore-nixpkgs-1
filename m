From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] postgresql{,TestHook}: avoid running postgresql during builds on darwin
Date: Sun, 23 Mar 2025 16:08:54 +0000
Message-ID: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to #371242. TLDR: Because of a [nix](https://github.com/NixOS/nix/issues/12548) [bug](https://git.lix.systems/lix-project/lix/issues/691), we disabled postgresql's tests again in d0f329628446a532a54a0ed29d0e9470b4811dbf (thanks @vcunat, that makes total sense!).

This cleans up the situation a bit more:
- Expands the comments for why we disabled the checks, according to what we know now.
- Marks `postgresqlTestHook` as broken on darwin, because it leads to exactly the same problems again and again.
- Re-enables tests for some packages, which were accidentally disabled in 9869d7f7466d3d4e4c5bca289f6c0e6df74bd0c1, where we moved from `checkPhase` to `installCheckPhase`.

I'll probably target the last commit at `haskell-updates` after a test run here to avoid merge conflicts.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392430
base-commit: f2638f7b2b2470b51769d20347c7ae927c0a8029
