From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Sat, 03 May 2025 08:01:53 +0000
Message-ID: <405256.c2863185392@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185392
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Early morning uncaffeinated brain, so this may be nonsense:

nspawn 'over mounts' some subdirectories of /proc, /sys to prevent access to certain resources:
```
proc on /proc type proc (rw,nosuid,nodev,noexec,relatime)
proc on /proc/sys type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/sys/net type proc (rw,nosuid,nodev,noexec,relatime)
proc on /proc/sys/net type proc (rw,nosuid,nodev,noexec,relatime)
proc on /proc/acpi type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/bus type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/fs type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/irq type proc (ro,nosuid,nodev,noexec,relatime)
proc on /proc/scsi type proc (ro,nosuid,nodev,noexec,relatime)
tmpfs on /proc/sys/kernel/random/boot_id type tmpfs (ro,nosuid,nodev,noexec,size=503920k,nr_inodes=819200,mode=755)
tmpfs on /proc/sys/kernel/random/boot_id type tmpfs (rw,nosuid,nodev,size=503920k,nr_inodes=819200,mode=755)
tmpfs on /proc/kmsg type tmpfs (rw,nosuid,nodev,size=503920k,nr_inodes=819200,mode=755)
```
That seems to trigger the kernel's "locked mount" logic (described in the links in first post) when the "do namespaces work (for sandboxing)" test in nix tries to overmount /proc itself with a 'fresh' procfs, and gives EPERM.

By over-mounting /proc first with an 'unsullied' procfs, before nix enters its user namespace (I'm not sure where this happens, I couldn't follow the code flow, but it must before the failing sandbox test), the locked mount logic doesn't apply and the test succeeds.

Note this doesn't affect ordinary nixos-configured nspawn containers, because they (I think) talk to the nix-daemon on the host, and don't try to run their own, so this is pretty obscure. It might possibly mess with some CI flows somewhere maybe though?

As I say, feel free to close it if that seems appropriate - it's arguably not nix's fault. I justed wanted the detail on the bug tracker for other people searching (or for me in six months when I forget all about it!)
