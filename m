From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/network-interfaces: wakeOnLan: error: cannot coerce a list to a string: [ "magic" ]
Date: Tue, 08 Jul 2025 05:38:52 +0000
Message-ID: <423402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423402
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

build is failing

### Steps to reproduce

- use `networking.interfaces."enp6s0".wakeOnLan.enable = true;`
- build

### Expected behaviour

no error

### Screenshots

### Relevant log output

```console
error:
       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/4966i5ggd17nvq2dn6kmkyqbzbb3dlj5-source/lib/modules.nix:1150:5:
         1149|
         1150|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1151|   };

       … while evaluating a branch condition
         at /nix/store/4966i5ggd17nvq2dn6kmkyqbzbb3dlj5-source/lib/modules.nix:1150:21:
         1149|
         1150|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1151|   };

       … while evaluating definitions from `/nix/store/m7h2sxjgpqq5yb6x3ygdir04lmv3hvwz-source/modules/transposition.nix':

       … while evaluating definitions from `/nix/store/g4x2rs428j9gihc7pqjxh7ymfgh03hpp-source/flake.nix, via option perSystem':

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."systemd/network/40-enp6s0.link".source':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/boot/networkd.nix':

       … while evaluating the option `systemd.network.units."40-enp6s0.link".text':

       … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/boot/networkd.nix':

       … while evaluating the option `systemd.network.links."40-enp6s0".linkConfig':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a list to a string: [ "magic" ]
┏━ 1 Errors:
 ⋮
┃        … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/etc/etc…
┃
┃        … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/etc/etc…
┃
┃        … while evaluating the option `environment.etc."systemd/network/40-enp6s0.link".source':
┃
┃        … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/boot/ne…
┃
┃        … while evaluating the option `systemd.network.units."40-enp6s0.link".text':
┃
┃        … while evaluating definitions from `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source/nixos/modules/system/boot/ne…
┃
┃        … while evaluating the option `systemd.network.links."40-enp6s0".linkConfig':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: cannot coerce a list to a string: [ "magic" ]
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 01:32:42 after 27s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/3bfycldr65kjr08cs1ms58q2m888dksi-cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

### Notify maintainers

@mweinelt maybe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423402
