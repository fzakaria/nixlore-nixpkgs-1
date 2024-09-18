From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] haskellPackages: Assorted build fixes
Date: Wed, 18 Sep 2024 08:24:42 +0000
Message-ID: <342755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342755
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch (PR #339272).

Tested the build with:
```
nix build --impure --expr 'let pkgs = (import ./. { system = "x86_64-linux"; });
in pkgs.haskellPackages.ghcWithHoogle (ps: with ps; [
  gi-gtk-declarative
  gi-gtk-declarative-app-simple
  reflex-gloss
  reflex-gi-gtk
  reflex-sdl2
  pipes-extras
  pipes-http
  vivid
  dear-imgui
])'
```

Upstream PRs:
- owickstrom/gi-gtk-declarative#118
- Gabriella439/Haskell-Pipes-Extras-Library#19
- Gabriella439/Haskell-Pipes-HTTP-Library#17
- merijn/broadcast-chan#19

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342755
base-commit: c681735bf737b461637da8c6e8897583eb605596
