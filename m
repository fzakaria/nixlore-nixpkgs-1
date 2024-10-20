From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] substituteAll: disallow invalid arguments, fix plasma-workspace
Date: Sun, 20 Oct 2024 18:38:59 +0000
Message-ID: <350039.c2425173098@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039#issuecomment-2425173098
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/2a95839037749bf59b4457699190eeffa491b2fb?narHash=sha256-MKLMLahlSmN9uartRtQ2guCJiBYHTpWmZLgYBdbM5dg%3D' (2024-10-20)
  → 'github:nixos/nixpkgs/06224675bbdd09e378047904aa80462d637d5422?narHash=sha256-KmgnqlChyeF23RcYTKGx2h5pEPoZwnG1BT0qMl/DRcQ%3D' (2024-10-20)
$ cat /proc/sys/kernel/hostname
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build .#nixosConfigurations."a7".config.system.build.toplevel -v --keep-going --keep-failed --out-link /tmp/nixos-rebuild.3NHLQi/result
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixos-system-a7-24.11.20241020.0622467'
         whose name attribute is located at /nix/store/zl080npmvz2a1ng7c9mmkgx0qy3i02q7-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-a7-24.11.20241020.0622467'
         at /nix/store/zl080npmvz2a1ng7c9mmkgx0qy3i02q7-source/nixos/modules/system/activation/top-level.nix:59:5:
           58|     passAsFile = [ "extraDependencies" ];
           59|     buildCommand = systemBuilder;
             |     ^
           60|

       … while evaluating the option `system.systemBuilderCommands':

       … while evaluating definitions from `/nix/store/zl080npmvz2a1ng7c9mmkgx0qy3i02q7-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activatableSystemBuilderCommands':

       … while evaluating definitions from `/nix/store/zl080npmvz2a1ng7c9mmkgx0qy3i02q7-source/nixos/modules/system/activation/switchable-system.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Argument names for `pkgs.substituteAll` must:
         - start with a lower case ASCII letter
         - only contain ASCII letters, digits and underscores
       Found invalid argument names: edk2-uefi-shell.
```
