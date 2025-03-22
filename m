From: "Chan-Siu-Man" <Chan-Siu-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-table-chinese: missing tables db and icons under share/ibus-table
Date: Sat, 22 Mar 2025 20:18:47 +0000
Message-ID: <392191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392191
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (25.05)

### Describe the bug

Chinese input methods (e.g., cangjie3, quick3, etc.) from `ibus-table-chinese` cannot be used, because the `share/ibus-table` directory is not generated since certain unstable revision on 2025-03-03.

`ibus-table-chinese` should have this structure:
```
$ nix run nixpkgs\#tree -- $(nix build --no-link --print-out-paths --override-flake nixpkgs github:NixOS/nixpkgs/2075894398f3e0d07793425f85282431761b4272 nixpkgs\#ibus-engines.table-chinese)

/nix/store/h6x6pgsdh38syz1lvlcf5j0h8aqwcws8-ibus-table-chinese-1.8.2
└── share
    ├── ibus-table
    │   ├── icons
    │   │   ├── array30-big.png
    │   │   ├── array30.png
    │   │   ├── cangjie3.svg
    ...
    │   │   └── yong.png
    │   └── tables
    │       ├── array30-big.db
    │       ├── array30.db
    │       ├── cangjie3.db
   ...
    │       └── yong.db
    └── ibus-table-chinese
        ├── AUTHORS
        ├── ChangeLog
        ├── COPYING
        └── README

```

But after 2025-03-03 of nixpkgs (e.g., at 95eacfb6d1accf8d59a9e570d26d04ad693d2ec3, possibly earlier), the `share/ibus-table` directory is missing, so `ibus-table-chinese` provides no input methods.

```
$ nix run nixpkgs\#tree -- $(nix build --no-link --print-out-paths --override-flake nixpkgs github:NixOS/nixpkgs/95eacfb6d1accf8d59a9e570d26d04ad693d2ec3 nixpkgs\#ibus-engines.table-chinese)

/nix/store/3sdjdmnrrj9wkhhg7b6svd3qlfgb5sqq-ibus-table-chinese-1.8.3
└── share
    └── ibus-table-chinese
        ├── AUTHORS
        ├── ChangeLog
        ├── COPYING
        └── README
```

### Steps to reproduce

Run `nix run nixpkgs\#tree -- $(nix build --no-link --print-out-paths nixpkgs\#ibus-engines.table-chinese)` and observe the output directory structure.

### Expected behaviour

`ibus-table-chinese` should contain `share/ibus-table`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
[ snipped as possibly not relevant ]
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers




### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392191
