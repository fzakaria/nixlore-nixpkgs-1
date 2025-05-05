From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.packagesFromDirectoryRecursive: prefer files over directories
Date: Mon, 05 May 2025 12:08:28 +0000
Message-ID: <404350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404350
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say I have a directory structure like this:

```
packages/build-support/
├── rust-lib
│   ├── foo.nix
│   ├── bar.nix
└── rust-lib.nix
```

I think it would be better to prefer `rust-lib.nix` over iterating over `rust-lib/*`. This allows overriding `rust-lib`, e.g. by making it a `makeScope`/`makeScopeWithSplicing`.

```nix
# packages/build-support/rust-lib.nix
{ lib, newScope }:

makeScope newScope (self:
  lib.packagesFromDirectoryRecursive {
    inherit (self) callPackage;
    directory = ./rust-lib;
  }
)
```

Right now the only way that I'm aware of to achieve this (without making the nesting worse) is to override the attrset coming out of `packagesFromDirectoryRecursive`. This works alright as long as the attribute you're trying to override is on the root level (`scope.rust-lib`). But if it's nested (e.g. `scope.build-support.rust-lib`), then this becomes more difficult to do correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404350
