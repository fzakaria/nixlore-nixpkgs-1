From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Mon, 23 Oct 2023 17:58:05 +0000
Message-ID: <262982.c1775726536@nixpkgs.nixlore.dev>
In-Reply-To: <262982@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1775726536
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or otherwise do the bpool style steup in our installer test

I think this is the best option. Updated the pr accordingly

EDIT: didn't actually work:

```
boot-after-install # [    7.622216] zfs-import-bpool-start[865]: importing ZFS pool "bpool"...
boot-after-install # [    7.623547] zfs-import-bpool-start[913]: cannot import 'bpool': pool was previously in use from another system.
boot-after-install # [    7.627490] zfs-import-bpool-start[913]: Last accessed by machine (hostid=8425e349) at Mon Oct 23 17:57:47 2023
boot-after-install # [    7.629955] zfs-import-bpool-start[913]: The pool can be imported, use 'zpool import -f' to import the pool.
boot-after-install # [    8.853775] I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 2
boot-after-install # [    8.855289] floppy: error 10 while reading block 0
boot-after-install # [    8.961528] zfs-import-bpool-start[984]: cannot import 'bpool': pool was previously in use from another system.
boot-after-install # [    8.963984] zfs-import-bpool-start[984]: Last accessed by machine (hostid=8425e349) at Mon Oct 23 17:57:47 2023
boot-after-install # [    8.967561] zfs-import-bpool-start[984]: The pool can be imported, use 'zpool import -f' to import the pool.
boot-after-install # [   10.174777] I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 2
boot-after-install # [   10.176120] floppy: error 10 while reading block 0
```

Not sure if it possible to easily fix this
