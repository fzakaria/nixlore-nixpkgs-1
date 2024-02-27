From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `OVMFFull.fd` [nixos-23.11]
Date: Tue, 27 Feb 2024 18:19:33 +0000
Message-ID: <291898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291898
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix build nixpkgs/nixos-23.11#OVMFFull.fd`

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/b5fvhhqy8432ddm7lpy3h3bk6c13rzbw-edk2-unvendored-src
source root is edk2-unvendored-src
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
'BaseTools' -> '/nix/store/cb5c3sy6r12qv8d2cfp7cji85jw3p7hi-edk2-202402/BaseTools'
cp: cannot create regular file 'OvmfPkg/Csm/Csm16/Csm16.bin': No such file or directory
/nix/store/0fpawyv7ya4h142g3pd59i2xhl763rs9-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

### Additional context

Seems to have broken just recently, since it was working before I ran a `nix flake update` today.

### Notify maintainers

@adamcstephens @raitobezarius

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20240225.5bf1cad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291898
