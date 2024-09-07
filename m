From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NixOS after #340379
Date: Sat, 07 Sep 2024 23:02:10 +0000
Message-ID: <340398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340398
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build NixOS with nixpkgs/master

### Build log
```
$ nix --extra-experimental-features nix-command flakes build .#nixosConfigurations."a7".config.system.build.toplevel -v --keep-going --keep-failed --out-link /tmp/nixos-rebuild.FCvNED/result
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixos-system-a7-24.11.20240907.68d785f'
         whose name attribute is located at /nix/store/psjch9zzjbm7nkzmvd4wljv21pijkfhy-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-a7-24.11.20240907.68d785f'
         at /nix/store/psjch9zzjbm7nkzmvd4wljv21pijkfhy-source/nixos/modules/system/activation/top-level.nix:53:5:
           52|     passAsFile = [ "extraDependencies" ];
           53|     buildCommand = systemBuilder;
             |     ^
           54|

       … while evaluating the option `system.systemBuilderCommands':

       … while evaluating definitions from `/nix/store/psjch9zzjbm7nkzmvd4wljv21pijkfhy-source/nixos/modules/system/boot/kernel.nix':

       … while evaluating the option `boot.initrd.prepend':

       … while evaluating definitions from `/nix/store/psjch9zzjbm7nkzmvd4wljv21pijkfhy-source/nixos/modules/hardware/cpu/amd-microcode.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'microcodeAmd' missing
       at /nix/store/psjch9zzjbm7nkzmvd4wljv21pijkfhy-source/nixos/modules/hardware/cpu/amd-microcode.nix:19:46:
           18|     # Microcode updates must be the first item prepended in the initrd
           19|     boot.initrd.prepend = lib.mkOrder 1 [ "${pkgs.microcodeAmd}/amd-ucode.img" ];
             |                                              ^
           20|   };
       Did you mean microcode-amd?
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@mweinelt @felixsinger

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.8, NixOS, 24.11 (Vicuna), 24.11.20240907.4f57b85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/plz85qwb8l9b8xq7l5jk7wkrrf1ixv67-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340398
