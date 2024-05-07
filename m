From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magic-wormhole
Date: Tue, 07 May 2024 15:21:42 +0000
Message-ID: <309863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309863
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build magic-wormhole

### Build log

Relevant bit at the end:
```
Successfully built magic_wormhole-0.14.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for magic_wormhole-0.14.0-py3-none-any.whl
  - zipstream-ng not installed
  - iterable-io not installed
```
### Additional context

Upstream added two dependencies, which were missed in 7eae7147a005b128c730afe87ce2509991ba9dbe

### Notify maintainers

@asymmetric

@mweinelt (as author of breaking commit)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(akho): `"home-manager"`
 - nixpkgs: `/nix/store/06789jrmrdmsvnp65qasq58i01x990x2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309863
