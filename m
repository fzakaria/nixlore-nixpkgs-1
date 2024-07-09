From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: magic-wormhole
Date: Tue, 09 Jul 2024 14:01:41 +0000
Message-ID: <325854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325854
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix build github:NixOS/nixpkgs/nixpkgs-unstable#magic-wormhole`

### Build log

```
❯ nix build github:NixOS/nixpkgs/nixpkgs-unstable#magic-wormhole
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'python3.12-magic-wormhole-0.14.0'
         whose name attribute is located at /nix/store/p8rwg1cl2d35k9yqib357n4sk67idj12-source/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-magic-wormhole-0.14.0'

         at /nix/store/p8rwg1cl2d35k9yqib357n4sk67idj12-source/pkgs/stdenv/generic/make-derivation.nix:376:7:

          375|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          376|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          377|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       error: magic-wormhole-transit-relay-0.2.1 not supported for interpreter python3.12
```

### Additional context

It seems like this doesn't build with python 3.12 anymore, which recently became the default.

It looks like python 3.12 might already be supported upstream, but not in the latest released version?
I found these two resolved issues:

* https://github.com/magic-wormhole/magic-wormhole/issues/509
* https://github.com/magic-wormhole/magic-wormhole/issues/506

For now I'll just switch to `magic-wormhole-rs`, which I read builds and works fine.

### Notify maintainers

@mjoerg 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix shell unstable#nix-info

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - channels(felix): `"nixpkgs-21.05.3892.70904d4a992, nixpkgs-unstable-21.11pre323790.5f0194220f2"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325854
