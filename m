From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset.fileFilter`: Predicate attribute for file extension
Date: Thu, 09 Nov 2023 00:36:02 +0000
Message-ID: <266362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266362
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Makes it more convenient to use `lib.fileset.fileFilter` to filter by file extension:
```nix
lib.fileset.fileFilter (file:
  lib.any file.hasExt [ "nix" "hs" ]
) ./.
```

Whereas previously this would've needed
```nix
lib.fileset.fileFilter (file:
  lib.any (ext: lib.hasSuffix ".${ext}" file.name) [ "nix" "hs" ]
) ./.
```

I'd imagine this should be fairly popular, but we need to confirm first.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Tests
- [x] Docs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266362
base-commit: 0b59886c20b7a5ad4f8da5809b9f4ef93bff0d9a
