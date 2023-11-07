From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `lib.fileset.optional :: Bool -> FileSet -> FileSet`
Date: Tue, 07 Nov 2023 17:32:33 +0000
Message-ID: <266106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266106
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OT: I would quite like to have `fileset.optional : Bool -> FileSet -> FileSet` such that `optional false x == fileset.empty`. Example:

```nix
mkDerivation(finalAttrs: {
  src = fileset.unions [
    ./src
    (fileset.optional finalAttrs.doCheck ./tests)
  ];
})
```

_Originally posted by @roberth in https://github.com/NixOS/nixpkgs/issues/265964#issuecomment-1799113787_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266106
