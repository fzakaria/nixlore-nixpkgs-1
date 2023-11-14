From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `fileset.fileFilter`: Restrict second argument to paths
Date: Tue, 14 Nov 2023 07:01:30 +0000
Message-ID: <267384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267384
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Note**
> This PR was dependent on https://github.com/NixOS/nixpkgs/pull/267381

## Description of changes

Currently [`fileFilter`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.fileset.fileFilter) has the type
```
(Attrs -> Bool) -> Fileset -> Fileset
```

The predicate function currently supports properties `name` and `type` of the file. However, it might be really useful to allow filtering files by their path. But for the sake of reproducibility, we shouln't allow the absolute path. So instead it should be a subpath instead. But then the question is, what should it be relative to?

So I propose to change the type signature of `fileFilter` to
```
(Attrs -> Bool) -> Path -> Fileset
```

instead, because it allows us to use the `Path` as the base for the subpath, allowing a future interface like this:
```nix
fileFilter (file: elem "target" file.components) ./.
```

While this change is backwards-incompatible, I think it's okay because:
- The `fileFilter` function is not yet in a stable NixOS release, it was only merged about [a month ago](https://github.com/NixOS/nixpkgs/pull/257356).
  - All public uses of the function on GitHub only pass a path
- Any `fileFilter pred fileset` can also be expressed as `intersection fileset (fileFilter pred path)` without loss of functionality.
  - This is furthermore pointed out in the new error message when a file set is passed
- Once fully stable, we can still relax the restriction, but it's harder to add new restrictions.

Ping @roberth @fricklerhandwerk 

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done
- [x] Added tests
- [x] Updated docs
- [x] Updated design document

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267384
base-commit: b5953ae45d2de05b33eba1e7b2c2a198f12e0c29
