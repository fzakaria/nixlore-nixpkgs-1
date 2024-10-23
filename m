From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gajim 1.9.5 misses the entire `/share` subdir
Date: Wed, 23 Oct 2024 06:36:40 +0000
Message-ID: <350652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350652
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As said in the title: no desktop entries, no manpages.
```console
❯ tree "$(nix build github:nixos/nixpkgs#gajim --no-link --print-out-paths)" -Ca -L 2 | less
/nix/store/jwl2r4ngc9yvknx2zrpkz6rc4w1agxhr-gajim-1.9.5
├── bin
│   ├── gajim
│   ├── gajim-remote
│   ├── .gajim-remote-wrapped
│   └── .gajim-wrapped
├── lib
│   └── python3.12
└── nix-support
    └── propagated-build-inputs
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Gajim v1.9.5 from any commit that has it (can reproduce it on current nixos-unstable and master HEADs)

### Expected behavior
Gajim v1.9.3 had those.
```console
❯ tree "$(nix build github:nixos/nixpkgs/a3c0b3b21515f74fd2665903d4ce6bc4dc81c77c#gajim --no-link --print-out-paths)" -Ca -L 2 | less
/nix/store/8vh1hk4qjp26a86dgypp0kx0m3nifs9r-gajim-1.9.3
├── bin
│   ├── gajim
│   ├── gajim-remote
│   ├── .gajim-remote-wrapped
│   └── .gajim-wrapped
├── lib
│   └── python3.12
├── nix-support
│   └── propagated-build-inputs
└── share
    ├── applications
    ├── icons
    ├── man
    └── metainfo
```
### Notify maintainers
maintainers: @7c6f434c @abbradar
the fella who did the update: @jfvillablanca

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350652
