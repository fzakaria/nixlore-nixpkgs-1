From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 03:35:25 +0000
Message-ID: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build cpufrequtils

### Build log
```console
# nix build --impure --expr "(import <nixpkgs> {}).cpufrequtils" --rebuild 
error: hash mismatch in fixed-output derivation '/nix/store/6vw0yhx4i6z1lidcjml5srhdw19n825j-cpufrequtils-008.tar.gz.drv':
         specified: sha256-AFOgcYPQaUg70GJhS8YcuAgMV32mHN9+ExsGThoa8Yg=
            got:    sha256-Tp2c1etXPVtMgryyios2+cqOeAQ2vHix+QxASIhEWnY=
```
### Additional context
I ran into this on 24.05, but it looks like master will have the same problem.

Looks like the debian mirror sneakily changed the content of their file :/
I have no idea if the changed content is trustworthy.

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/vypacpm490yp6k937abj9qfz63w39r3a-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346792
