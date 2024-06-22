From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Sat, 22 Jun 2024 17:57:06 +0000
Message-ID: <321055.c2184131334@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2184131334
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I have a fix for these test failures now. The tests work if you add this:

```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 3f57a64333dd..d3e870f7922a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1144,6 +1144,7 @@ in {

     createPartitions = ''
       installer.succeed(
+        "modprobe bcachefs",
         "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
         + " mkpart primary ext2 1M 100MB"          # /boot
         + " mkpart primary linux-swap 100M 1024M"  # swap
@@ -1213,6 +1214,7 @@ in {

     createPartitions = ''
       installer.succeed(
+        "modprobe bcachefs",
         "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
         + " mkpart primary ext2 1M 100MB"          # /boot
         + " mkpart primary linux-swap 100M 1024M"  # swap

```

I am not sure why this is needed _now_ and if that's a problem or normal. Without explicitly loading bcachefs, the mount succeeds still but then the fs cannot be used in any way. It appears that nixos-generate-config just blocks forever trying to write to a file inside of the fs.

---

I was also sidetracked by something else: I have `TMPDIR=/var/tmp` set for nix-daemon.service because large builds like the kernel end up exhausting the my tmpfs-backed `/tmp`, which is the default build dir for nix. The problem is that these tests fail if I build them in my bcachefs-backed `/var/tmp` with kernel messages like this:

```
installer # [   65.856006] bcachefs (vda3 inum 1879055323 offset 3871232): data data checksum error, type crc32c: got 00000000 should be ee7e0061
installer # [   65.856683] bcachefs (vda3 inum 1879055323 offset 3871232): no device to read from
installer # [   65.857233] bcachefs (vda3 inum 1879055323 offset 3871232): read error 3 from btree lookup
installer # [   65.858518] bcachefs (vda3 inum 1879055323 offset 3871232): data data checksum error, type crc32c: got 00000000 should be ee7e0061
installer # [   65.859271] bcachefs (vda3 inum 1879055323 offset 3871232): no device to read from
installer # [   65.859642] bcachefs (vda3 inum 1879055323 offset 3871232): read error 3 from btree lookup
```

Here is the full log for `# nix build --rebuild --option build-dir /var/tmp -L .#nixosTests.installer.bcachefsSimple` 
[test-build-log.txt](https://github.com/user-attachments/files/15937804/test-build-log.txt)
