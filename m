From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.onnx
Date: Sun, 14 Jan 2024 18:06:31 +0000
Message-ID: <280987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280987
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python3Packages.onnx`

### Build log

https://gist.github.com/sersorrel/c2c0476446c390e1a2ffc3d0b47a1b5b

### Additional context

Good commit bd645e8668ec6612439a9ee7e71f7eac4099d4f6, bad commit 9b19f5e77dd906cb52dade0b7bd280339d2a1f3d. I tried to bisect this but https://github.com/NixOS/nixpkgs/pull/275828 gets in the way and means there's too much to rebuild; I can't get hydrasect to work, and nixpkgs-staging-bisecter wants to spend literally an entire week evaluating about half a million commits before it does anything.

This additionally breaks `obs-studio-plugins.obs-backgroundremoval`, which is how I originally noticed the problem.

### Notify maintainers

@acairncross

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20240102.bd645e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280987
