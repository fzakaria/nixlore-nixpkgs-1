From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild` hangs when building/switching system
Date: Thu, 13 Jun 2024 02:05:05 +0000
Message-ID: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm experiencing a bug where, every time I try to do `nixos-rebuild switch`, nixos-rebuild boot` or similar, it responds with the following:
```
Failed to start transient service unit: Unit nixos-rebuild-switch-to-configuration.service was already loaded or has a fragment file.
```
It then hangs indefinitely.

I'm not exactly sure how to reproduce this, as I have a complex multi-repo flake, and furthermore, the results don't seem to be consistent. This issue crops up on exactly one of my servers, but none of the 15 or so other Nix systems I maintain with the same multi-system flake. Which makes me think it's some stale piece of state.

### Expected behavior
I expect to be able to rebuild the system configuration without hanging indefinitely or error messages.

### Additional context
Given the system in question is one of my build servers, I rarely if ever do garbage collection, since I like to keep old versions for reference.

### Notify maintainers

@roberth
@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.11, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nixPath`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319440
