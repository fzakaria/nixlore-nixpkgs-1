From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset`: Implicitly coerce lists to unions
Date: Tue, 14 Nov 2023 07:27:22 +0000
Message-ID: <267387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267387
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For all `lib.fileset` functions taking file sets as arguments, it would be possible to implicitly coerce list types to the union of their elements. So e.g.

```nix
let
  fs = lib.fileset;
in
fs.toSource {
  root = ./.;
  fileset = fs.difference
    (fs.unions [
      ./Makefile
      ./src
    ])
    (fs.unions [
      ./src/tests
      ./src/main.o
    ]);
}
``` 

could be shortened to

```nix
let
  fs = lib.fileset;
in
fs.toSource {
  root = ./.;
  fileset = fs.difference
    [
      ./Makefile
      ./src
    ]
    [
      ./src/tests
      ./src/main.o
    ];
}
```

I did think of this while developing the library, but held back because I wasn't sure about the implications, especially regarding the duality of `union` and `intersection`.

But now that we decided [against having a list version of `intersection`](https://github.com/NixOS/nixpkgs/tree/master/lib/fileset#no-intersection-for-lists), it has become pretty clear that union is the one and only operation that would make sense to use by default for lists.

@alyssais would [probably like this](https://github.com/NixOS/nixpkgs/issues/266106#issuecomment-1806331439).

This issue is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267387
