From: "Thain" <Thain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: KMonad 0.4.2
Date: Mon, 15 Apr 2024 12:24:53 +0000
Message-ID: <304255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304255
X-GitHub-Login: Thain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `build nix-shell -p haskellPackages.kmonad`

### Build log

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/lxdbf0xyyr69pi1j5wgzh5snj0rim5xi-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/lxdbf0xyyr69pi1j5wgzh5snj0rim5xi-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:378:7:

          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: Package ‘kmonad-0.4.2’ in /nix/store/lxdbf0xyyr69pi1j5wgzh5snj0rim5xi-nixos/nixos/pkgs/development/haskell-modules/hackage-packages.nix:180368 is marked as broken, refusing to evaluate.
```

### Additional context

Also discussed in [#84550](https://github.com/NixOS/nixpkgs/issues/84550) and [#224190](https://github.com/NixOS/nixpkgs/issues/224190)

### Notify maintainers

@david-janssen

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05pre581229.f8e2ebd66d09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304255
