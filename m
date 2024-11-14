From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Thu, 14 Nov 2024 05:52:50 +0000
Message-ID: <319533.c2475475939@nixpkgs.nixlore.dev>
In-Reply-To: <319533@nixpkgs.nixlore.dev>
References: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533#issuecomment-2475475939
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still present in latest NixOS unstable, it can be reproduced by going into the minimal installer and making a simple flake configuration with the following (in addition to normal stuff like filesystems bootloader etc.):
```nix
{
  system.etc.overlay = {
    enable = true;
    mutable = false;
  };

  boot.initrd.systemd.enable = true;
  services.userborn.enable = true;

  users.users.foobar = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "foobar";
  };
}
```
Doing a `nixos-install --no-channel-copy --flake path:/path/to/flake#foobar` yields this:

Broken installer logs
<pre>
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.IT2ZwvUdyW/nixos-etc-m
etadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/58wzhs5xx51zyghmawm1l5s0kbn3mlwp-etc-metadata.erofs: can't fin
d in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.IT2ZwvUdyW/nixos-etc.X
XXXXXXXXX’: No such file or directory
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
Error: Failed to parse os-release

Caused by:
    0: Failed to read /etc/os-release
    1: No such file or directory (os error 2)
</pre>

From my understanding, some part of `nixos-install` creates files in `/etc`, namely `/etc/NIXOS` and `/etc/mtab`. Then, when it tries to switch to configuration, it sees `/etc` already exists and has files in it, thereby assuming that it's a running system with an existing `/etc`, so it tries to remount it, which fails disastrously since it's not a booted system.

I have found that it can be kinda worked around by doing this:
```
mkdir /mnt/tmp
mount -o bind /tmp /mnt/tmp
mount -o bind /proc /mnt/proc
mount -o bind /sys /mnt/sys
mount -o bind /dev /mnt/dev
cp /etc/os-release /mnt/etc/
```
Then running `nixos-install` again, it will still fail to mount `/etc`, with the following logs:

Almost-working installer logs
<pre>
building the flake in path:/tmp/etc/nixos?lastModified=1731562727&narHash=sha256
-IVvqimmdY/4mDWtUSVaV11oafe7xUmZQZhe8mphCptM%3D...
installing the boot loader...
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc-m
etadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/58wzhs5xx51zyghmawm1l5s0kbn3mlwp-etc-metadata.erofs: can't fin
d in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc.X
XXXXXXXXX’: No such file or directory
mount: bad usage
Try 'mount --help' for more information.
mount: overlay: can't find in /etc/fstab.
Moving mount
Mounting beneath top mount
Success | move-mount.c: 443: main: Invalid number of arguments 1
umount: /etc: not mounted
umount: : no mount point specified.
rmdir: failed to remove '': No such file or directory
Activation script snippet 'etc' failed (1)
Initializing machine ID from random generator.
Created "/efi/EFI".
Created "/efi/EFI/systemd".
Created "/efi/EFI/BOOT".
Created "/efi/loader".
Created "/efi/loader/entries".
Created "/efi/EFI/Linux".
Copied "/nix/store/319jgkg1cbmgz076yq2pxpnxpd526cjg-systemd-256.7/lib/systemd/bo
ot/efi/systemd-bootaa64.efi" to "/efi/EFI/systemd/systemd-bootaa64.efi".
Copied "/nix/store/319jgkg1cbmgz076yq2pxpnxpd526cjg-systemd-256.7/lib/systemd/bo
ot/efi/systemd-bootaa64.efi" to "/efi/EFI/BOOT/BOOTAA64.EFI".
Random seed file /efi/loader/random-seed successfully written (32 bytes).
Successfully initialized system token in EFI variable with 32 bytes.
Created EFI boot entry "Linux Boot Manager".
warning: the group 'nixbld' specified in 'build-users-group' does not exist
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc-m
etadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/58wzhs5xx51zyghmawm1l5s0kbn3mlwp-etc-metadata.erofs: can't fin
d in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc.X
XXXXXXXXX’: No such file or directory
mount: bad usage
Try 'mount --help' for more information.
mount: overlay: can't find in /etc/fstab.
Moving mount
Mounting beneath top mount
Success | move-mount.c: 443: main: Invalid number of arguments 1
umount: /etc: not mounted
umount: : no mount point specified.
rmdir: failed to remove '': No such file or directory
Activation script snippet 'etc' failed (1)
remounting /etc...
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc-m
etadata.XXXXXXXXXX’: No such file or directory
mount: /nix/store/58wzhs5xx51zyghmawm1l5s0kbn3mlwp-etc-metadata.erofs: can't fin
d in /etc/fstab.
mktemp: failed to create directory via template ‘/mnt/tmp.HXdCRHTu4x/nixos-etc.X
XXXXXXXXX’: No such file or directory
mount: bad usage
Try 'mount --help' for more information.
mount: overlay: can't find in /etc/fstab.
Moving mount
Mounting beneath top mount
Success | move-mount.c: 443: main: Invalid number of arguments 1
umount: /etc: not mounted
umount: : no mount point specified.
rmdir: failed to remove '': No such file or directory
Activation script snippet 'etc' failed (1)
setting root password...
passwd: Cannot determine your user name.
Setting a root password failed with the above printed error.
You can set the root password manually by executing `nixos-enter --root '/mnt'`
and then running `passwd` in the shell of the new system.
</pre>

It looks like it failed. But if you reboot... it boots fine! (and make sure to `rm -rf` the fake `/mnt/etc` that is created by `nixos-install`)

From a bit of digging looks like the offending script is [here](https://github.com/NixOS/nixpkgs/blob/19d66fab291f90ce56d0479b128cc7a5271bf666/nixos/modules/system/etc/etc.nix#L232), and it's compounded by some other bug that requires `/etc/os-release` to be present in the mountpoint? I think there is 2 separate bugs here.
