From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncdu on Darwin
Date: Sat, 10 Feb 2024 20:30:29 +0000
Message-ID: <287861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287861
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix build nixpkgs#ncdu` on Darwin

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/s7smxibjail9wlambl6ylbi0ifvrpi2h-ncdu-2.3.tar.gz
source root is ncdu-2.3
setting SOURCE_DATE_EPOCH to timestamp 1691157970 of file ncdu-2.3/ncdu.1
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
zig build flags: -Dcpu=baseline -Doptimize=ReleaseSafe -Dpie=true
error: unable to create compilation: DarwinSdkNotFound
```
### Additional context

This seems to be the first failure on Hydra: https://hydra.nixos.org/build/247187184

These `DarwinSdkNotFound` errors also affect other packages using Zig, such as `dt`: https://hydra.nixos.org/build/248856951

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/y7k6gpjwwspbpwvw3vax3xc3y53qg0rj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287861
