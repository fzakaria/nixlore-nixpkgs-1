From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset.fileFilter` should allow filtering by file subpath/components
Date: Thu, 23 Nov 2023 22:02:39 +0000
Message-ID: <269504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently the predicate of [`lib.fileset.fileFilter`](function-library-lib.fileset.fileFilter) only gets `name`, `type` (and [soon `hasExt`](https://github.com/NixOS/nixpkgs/pull/266362)).

There's no way to filter by the subpath/components of the file, something like this:
```nix
lib.fileset.fileFilter (file:
  lib.lists.hasSuffix [ "foo" "bar" ] file.components
) ./.
```

(`hasSuffix` currently also doesn't exist)

Some ideas:
- `file.components :: [ String ]`: File components, always at least one element for the file's name
- `file.subpath :: String`: The file's [subpath](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.path.subpath.isValid)
- `file.dirComponents :: [ String ]`: Directory components, can be empty for files in the root level
- `file.dirSubpath :: String`: Directory subpath, can be `./.` for files in the root level

This feature request is the motivation behind https://github.com/NixOS/nixpkgs/pull/267384.

This issue is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269504
