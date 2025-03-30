From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild build-image` does not list available image variant if grub is disabled
Date: Sun, 30 Mar 2025 14:42:35 +0000
Message-ID: <394626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394626
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the manpage suggests, `nixos-rebuild build-image` should list all available image variants. However, due to config value collision with some of internally defined image variants, it may not be able to print correctly, but print following error:
```
=> nixos-rebuild build-image
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while evaluating attribute 'linode'

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/<nixpkgs-hash>-source/lib/modules.nix:974:5:
          973|
          974|     optionalValue =
             |     ^
          975|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition
         at /nix/store/<nixpkgs-hash>-source/lib/modules.nix:975:7:
          974|     optionalValue =
          975|       if isDefined then { value = mergedValue; }
             |       ^
          976|       else {};

       … while evaluating definitions from `/nix/store/<nixpkgs-hash>-source/nixos/modules/image/images.nix':

       … while evaluating the option `system.build':

       … while evaluating definitions from `/nix/store/<nixpkgs-hash>-source/nixos/modules/system/boot/loader/grub/grub.nix':

       … while evaluating the option `boot.loader.grub.enable':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `boot.loader.grub.enable' has conflicting definition values:
       - In `/nix/store/<nixpkgs-hash>-source/nixos/modules/virtualisation/linode-config.nix': true
       - In `/nix/store/<my-config-hash>-source/mod/nixos/boot/sdboot.nix': false
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
(Nixpkgs checkout `25.05.20250307.36fd87b (Warbler)`)

This should be because `build-image` does not treat the set of image variants as lazy attribute set, but evaluating all of those derivations eagerly. This is not required to list available variants.

-----
@phaer @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394626
