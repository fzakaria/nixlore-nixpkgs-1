From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: textnets
Date: Tue, 27 Feb 2024 23:16:09 +0000
Message-ID: <291937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291937
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. build `scapy`, it will fail when it can't find `textnets`
2. Or check hydra:
```console
> hydra-check textnets

Build Status for nixpkgs.textnets.x86_64-linux on unstable
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.
```
### Build log
```
...
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textnets-0.9.3-cp311-cp311-manylinux_2_38_x86_64.whl
  - igraph<0.11.0,>=0.10.5 not satisfied by version 0.11.4
  - leidenalg<0.10.0,>=0.9.0 not satisfied by version 0.10.2
 ```
### Additional context

1. `relaxDepsHook` works, but also generates deprecation warnings.
2. Release 0.9.3 (as used by Hydra) isn't an official release at Github.
3. Release 0.9.4 fixes the deprecation warnings (save for `pandas` flagging a future dependency and one other future.)

Bump to version 0.9.4 coming momentarily.

### Notify maintainers

@GaetanLepage

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240224.73de017`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291937
