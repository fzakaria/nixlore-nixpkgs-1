From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild` failed to run in rescue USB `chroot` when `sudo` is not installed (used `doas` instead)
Date: Fri, 17 Nov 2023 16:22:47 +0000
Message-ID: <268134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268134
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing the latest stable NixOS.
I followed [this guide](https://nixos.wiki/wiki/Doas) to use `doas` instead of `sudo`.
It works fine.

Today I have to use live USB to rescue my OS, because I messed up with the `hardware-configuration.nix` and it was no longer bootable.
In the chroot environment after running `nixos-enter`, `nixos-rebuild switch` failed to run because it hit this line:
https://github.com/NixOS/nixpkgs/blob/08be2ef0bfd785b984bd0fc66d764b153afaf28f/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L161

And I have to remove the `"${maybeSudo[@]}"` in this line manually to make it run (with some error, but at least it process `hardware-configuration.nix` and the OS is bootable again after that).
https://github.com/NixOS/nixpkgs/blob/08be2ef0bfd785b984bd0fc66d764b153afaf28f/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L189


Am I doing something wrong?


By the way, in the [doas wiki](https://nixos.wiki/wiki/Doas),
The syntax of `security.doas.extraRules = { ... }` is wrong.
It should be `security.doas.extraRules = [{ ... }]`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268134
