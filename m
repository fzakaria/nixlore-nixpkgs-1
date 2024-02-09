From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskellPackages.gi-gtk_4: Build fixes
Date: Fri, 09 Feb 2024 13:06:01 +0000
Message-ID: <287483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287483
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch (PR #279413).

The dependencies for `gi-gtk-4.0.8` are fixed with overrides and a workaround is added for the command-line length limit being exceeded due to an enormous list of pkg-config dependencies.

The `__onlyPropagateKnownPkgConfigModules` workaround used here depends on PR #285125 being completed and merged to master. Without the relevant `meta.pkgConfigModules` changes, this PR fails to build.

Tested with:
```
nix build .#haskellPackages.gi-adwaita
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287483
base-commit: 63f3a9268c2d9142b3908a75d594b7082bf55dfc
