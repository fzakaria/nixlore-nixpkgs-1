From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `fileset.fileFilter`: Don't run predicate unnecessarily
Date: Tue, 14 Nov 2023 06:36:22 +0000
Message-ID: <267381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267381
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Before:

    nix-repl> :a lib.fileset
    
    nix-repl> trace (fileFilter (file: builtins.trace file.name false) ./default.nix)
    trace: README.md
    trace: benchmark.sh
    trace: default.nix
    trace: internal.nix
    trace: mock-splitRoot.nix
    trace: tests.sh

After:

    nix-repl> trace (fileFilter (file: builtins.trace file.name false) ./default.nix)
    trace: default.nix

Note that even if the filter returned true before, the files weren't added to the store, so this is just a performance and laziness improvement and arguably not a bug fix.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Cleaned up surrounding code
- [x] Added tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267381
base-commit: ebc36f09d75fd7b2bc64135b84ae14e54ccc5759
