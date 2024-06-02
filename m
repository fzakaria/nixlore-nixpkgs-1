From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sun, 02 Jun 2024 13:40:56 +0000
Message-ID: <316668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This a first half of #49862. Basically, this is a noop cleanup that keeps all the `fetch*` names as they are now, while introducing the new `config.fetchedSourceNameDefault` option.

# Changes

This patch adds `lib.repoRevToName` function that generalizes away most of the code used for derivation name generation by `fetch*` functions (`fetchzip`, `fetchFromGitHub`, etc, except those which are delayed until latter commits for mass-rebuild reasons).

It's first argument controls how the resulting name will look (see below).

Since `lib` has no equivalent of Nixpkgs' `config`, this patch adds `config.fetchedSourceNameDefault` option to Nixpkgs and then re-exposes `lib.repoRevToName config.fetchedSourceNameDefault` expression as `pkgs.repoRevToNameMaybe` which is then used in `fetch*` derivations.

The result is that different values of `config.fetchedSourceNameDefault` now control how the `src` derivations produced by `fetch*` functions are to be named, e.g.:

- `fetchedSourceNameDefault = "source"` (the default):

        $ nix-instantiate -A fuse.src
        /nix/store/<hash>-source.drv

- `fetchedSourceNameDefault = "versioned"`:

        $ nix-instantiate -A fuse.src
        /nix/store/<hash>-libfuse-2.9.9-source.drv

- `fetchedSourceNameDefault = "full"`:

        $ nix-instantiate -A fuse.src
        /nix/store/<hash>-libfuse-2.9.9-github-source.drv

See documentation of `config.fetchedSourceNameDefault` for more info.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316668
base-commit: 8a5df70796fe398f6738212a496c5a0ed462672e
