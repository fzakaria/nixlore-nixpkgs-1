From: "AbstractClass" <AbstractClass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeepassXC pkg in MacOS does not link binaries
Date: Mon, 25 Nov 2024 17:22:35 +0000
Message-ID: <359061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359061
X-GitHub-Login: AbstractClass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The KeepassXC package comes with several binaries located at `.../Applications/KeepassXC.app/Contents/MacOS`. Theses binaries are not linked into the system path.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install and run the KeepassXC package: `nix-shell -p keepassxc`
2. List the contents of `${pkgs.keepassxc}/Applications/KeepassXC.app/Contents/MacOS` and observe that `keepassxc-cli` is present
3. Attempt to call the `keepassxc-cli` binary and observe the command is not found

## Expected behavior

When the package is installed these binaries should be made available in the system path. Running `keepassxc-cli` and `keepassxc-proxy` should successfully call the binaries.

## Screenshots

## Additional context

The desired behaviour is present in the Homebrew cask for KeepassXC

## Metadata

```
- system: `"aarch64-darwin"`
- host os: `Darwin 24.1.0, macos 15.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"nixos-unstable, nixpkgs"`
- nixpkgs: `/nix/store/csfywra6032psndgna9qcbdads87gmzw-source`
```

## Notify maintainers

@BlankParticle 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359061
