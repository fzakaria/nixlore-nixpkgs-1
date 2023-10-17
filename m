From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Tue, 17 Oct 2023 22:22:56 +0000
Message-ID: <261732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Another split off from https://github.com/NixOS/nixpkgs/pull/222981, motivated by @alyssais's comment [here](https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1767112029). This introduces one new function:
- `lib.fileset.fromSource`: Create a file set from a filtered local source as produced by the `lib.sources` functions.
  ```nix
  lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.intersection
      (lib.fileset.fromSource (lib.sources.cleanSource ./.))
      (lib.fileset.unions [
        ./Makefile
        ./src
      ]);
  }
  ```

This is mainly useful for migration from `lib.sources`-based filtering. In the future we should have a convenience function in `lib.fileset` that could take over.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Tests
- [x] Clean code
- [x] Documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261732
base-commit: abdb350e0413943e287e853e4fc8042911c192f6
