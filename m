From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex: Pattern files not found if used from nix-shell
Date: Fri, 26 Jul 2024 21:27:54 +0000
Message-ID: <330271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330271
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The list of pattern files to import is empty if imhex is run from nix-shell. Works correctly if installed using nix-env.

### Steps To Reproduce

1. `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b93b4e9b527904aadf52dba6ca35efde2067cbd4.tar.gz -p imhex --run 'imhex /bin/sh'`
or
`nix-shell -I nixpkgs=https://github.com/eclairevoyant/nixpkgs/archive/imhex-fix.tar.gz -p imhex --run 'imhex /bin/sh'`

Version of imhex from unstable and nixos-24.05 crashes. Commit b93b4e9b527904aadf52dba6ca35efde2067cbd4 is the latest working version of imhex. The second command is the not yet merged fix. The issue is present in both version.

2. Go to `File` > `Import...` > `Pattern file`.
3. The list of files is empty.

### Expected behavior

The list should contain .hexpat files form imhex database.

### Notify maintainers

@kashw2 @cafkafk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.3164.63d37ccd2d17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(nix): `""`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware, nixos-unstable, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330271
