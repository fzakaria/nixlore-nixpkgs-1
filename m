From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-install not work combined with system.etc.overlay.enable
Date: Tue, 10 Dec 2024 18:41:56 +0000
Message-ID: <364006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364006
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

nixos-install is not compatible with system.etc.overlay enabled.
In my opinion during executing:
https://github.com/NixOS/nixpkgs/blob/9ad61cfc19c1f66e7d7d1ac9c71ae1b187065580/nixos/modules/system/etc/etc.nix#L232-L245
Enviroment varialbe TMPDIR is pointed to absolute path "root path" not "chrooted path".

Installation failed because of:
```
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.c4Gagx63Wy/nixos-etc-metadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/0fi088xpw8irvwzk64byvk9jb21v39vz-etc-metadata.erofs: can't find in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.c4Gagx63Wy/nixos-etc.XXXXXXXXXX’: No such file or directory
mount: bad usage
Try 'mount --help' for more information.
mount: overlay: can't find in /etc/fstab.
findmnt: can't read /proc/mounts: No such file or directory
Moving mount
Mounting beneath top mount
Success | move-mount.c: 443: main: Invalid number of arguments 1
umount: failed to parse /proc/self/mountinfo: No such file or directory
umount: : umount failed: No such file or directory.
rmdir: failed to remove '': No such file or directory
findmnt: can't read /proc/mounts: No such file or directory
Activation script snippet 'etc' failed (1)
warning: /root/.nix-defexpr/channels exists, but channels have been disabled.
warning: /nix/var/nix/profiles/per-user/root/channels exists, but channels have been disabled.
Due to https://github.com/NixOS/nix/issues/9574, Nix may still use these channels when NIX_PATH is unset.
Delete the above directory or directories to prevent this.
Error: Failed to parse os-release
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. I check out https://git.sr.ht/~r-vdp/nixos-config/ configuration
2. sudo nix --experimental-features "nix-command flakes" run 'github:nix-community/disko' -- --mode disko --flake "path://$PWD#hostname"
3. sudo nixos-install --root /mnt --flake .#hostname --impure

## Expected behavior

nixos-install should work normaly

## Additional context

A few months ago, installation worked (on my current computer). 

## Metadata
 
Nixos run from installation disc:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05.6668.e8c38b73aeb2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

## Notify maintainers
@r-vdp is your configuration :-) maybe you can check it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364006
