From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using the `dockutil` package triggers a swift recompilation on macOS
Date: Sun, 06 Oct 2024 12:38:02 +0000
Message-ID: <346866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346866
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If the `dockutil` package is used on macOS nix doesn't get `swift5.8` from the cache triggering a multi-hour compilation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#dockutil`
2. See how the `swift5.8` package is recompiled

### Expected behavior
`swift5.8`should just be get from the cache.

### Screenshots
https://github.com/user-attachments/assets/e1052c1e-f5c6-4c10-b706-229df79c8920

### Additional context
None.

### Notify maintainers
@tboerger

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346866
