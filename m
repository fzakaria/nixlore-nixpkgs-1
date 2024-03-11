From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AAAAAASomeThingsFailToEvaluate mentions nonexistant file
Date: Mon, 11 Mar 2024 13:44:07 +0000
Message-ID: <294986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294986
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
       error: Please be informed that this pseudo-package is not the only part
       of Nixpkgs that fails to evaluate. You should not evaluate
       entire Nixpkgs without some special measures to handle failing
       packages, like using pkgs/top-level/release-attrpaths.nix.
```
`pkgs/top-level/release-attrpaths.nix` is a nonexistent file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix repl`
2. `nix-repl> pkgs = import <nixpkgs> {}`
3. `nix-repl> pkgs.lib.attrsets.foldlAttrs (a: name: p: (if (p ? setupHook) then (a ++ [ name ]) else a)) [] pkgs`

### Expected behavior
the outputted error message probably should point to the file that exists, `release-attrpaths-superset.nix`.

### Additional context
additionally, i can't actually find where `AAAAAASomeThingsFailToEvaluate` is defined in nixpkgs.

if i could find the file, this would likely be a trivial text fix.

### Notify maintainers
i can't find the relevant file, so i don't know who to ping.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.4315.c68a9fc85c2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(binarycat): `"stable-23.05, unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/home/binarycat/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294986
