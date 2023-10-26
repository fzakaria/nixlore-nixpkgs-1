From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] `lib.fileset.toSource`: Improve error for unknown file types
Date: Thu, 26 Oct 2023 00:22:37 +0000
Message-ID: <263478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263478
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently when you try to import an unknown file type into the Nix store using `lib.fileset.toSource`, you get this error:

```
$ mkfifo foo

$ nix repl

nix-repl> fileset.toSource { root = ./.; fileset = ./foo; } 
error: file '/home/tweagysil/src/nixpkgs/filesets/foo' has an unsupported type
```

We can do better, with this PR:

```
nix-repl> fileset.toSource { root = ./.; fileset = ./foo; } 
error: lib.fileset.toSource: `fileset` contains the file /home/tweagysil/src/nixpkgs/filesets/foo
    This file is neither a regular file nor a symlink, the only file types supported by the Nix store.
    Therefore the file set cannot be added to the Nix store as is. Make sure to not include that file to avoid this error.
```

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Added a test case and ran the tests (`lib/fileset/tests.sh`)
- [x] Ran the benchmark, no performance regression (`lib/fileset/benchmark.sh`)
- [x] Documented the code

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263478
base-commit: 38e0d826c8896d0d6d14877e4b843f5812fd972d
