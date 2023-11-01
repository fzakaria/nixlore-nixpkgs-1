From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Wed, 01 Nov 2023 21:34:40 +0000
Message-ID: <264891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds two new functions to `lib.fileset`:

- `lib.fileset.gitTracked :: Path -> FileSet`: Create a file set containing all [Git-tracked files](https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository) in the working tree of a local Git repository.
  ```nix
  lib.fileset.gitTracked ./.
  ```
- `lib.fileset.gitTrackedWith :: { recurseSubmodules :: Bool ? false } -> Path -> FileSet`: Same, but optionally also recurse into submodules.
  ```nix
  lib.fileset.gitTrackedWith { recurseSubmodules = true; } ./.
  ```

These functions are useful since it's very common to only want to include files tracked by Git. So much so that Flakes does it by default.

Combined with the fact that Flakes currently always copies all files to the Nix store, these functions are somewhat useless with Flakes:
- If you use this for a `git+file:` input, Flakes will have already implicitly filtered out all files not tracked by Git, including `.git`, so this function can't even be called on the local directory then.
- If you use a `path:.` input instead of implicitly letting Flakes treat it as a Git directory, it will import all files into the Nix store, which is exactly what this library is trying to let you control.
- Even disregarding the above, there's a problem preventing this function from being usable here as is: https://github.com/NixOS/nix/issues/9292

But for stable Nix, these functions are a requirement, since it's not otherwise possible to create a file set from just Git-tracked files (`builtins.fetchGit` returns a store path, which doesn't work with file sets).

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Interface decided
- [x] Code comments
- [x] User documentation
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264891
base-commit: b28c9ac0a4ecb8b978e71555ca52e604b5802e2d
