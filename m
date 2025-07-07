From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable Virtualbox guest modules
Date: Mon, 07 Jul 2025 11:21:19 +0000
Message-ID: <421925.c3044570586@nixpkgs.nixlore.dev>
In-Reply-To: <421925@nixpkgs.nixlore.dev>
References: <421925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421925#issuecomment-3044570586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a kernel panic / build failure on `nix-build -A nixosTests.virtualbox.simple-gui`:
```
these 7 derivations will be built:
  /nix/store/1dpjpxh418zw7l5m89mqc2439cs8whc0-virtualbox-image.drv
  /nix/store/rnrkmpxx3iixz8y2pjqwyp2bckl52awp-virtualbox-image.drv
  /nix/store/s2vcfal661ip5p90pmzfszg0lxlxblcj-virtualbox-image.drv
  /nix/store/w9kkhc2yjriza7q9bhd389ps7frs3mpk-virtualbox-image.drv
  /nix/store/wzyjjqjilzq4hyfgkpgb63ls5zzzc8y6-virtualbox-image.drv
  /nix/store/0xf9br2ps1yv085hbgxby8rk4pph2haa-nixos-test-driver-virtualbox-simple-gui.drv
  /nix/store/qhr2gwg6lm1psm0i1xfl0zjsxggcxjwc-vm-test-run-virtualbox-simple-gui.drv
building '/nix/store/1dpjpxh418zw7l5m89mqc2439cs8whc0-virtualbox-image.drv'...
building '/nix/store/rnrkmpxx3iixz8y2pjqwyp2bckl52awp-virtualbox-image.drv'...
building '/nix/store/s2vcfal661ip5p90pmzfszg0lxlxblcj-virtualbox-image.drv'...
building '/nix/store/w9kkhc2yjriza7q9bhd389ps7frs3mpk-virtualbox-image.drv'...
building '/nix/store/wzyjjqjilzq4hyfgkpgb63ls5zzzc8y6-virtualbox-image.drv'...
copying 0 paths...
Formatting '/build/qimage', fmt=raw size=104857600
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for '/build/qimage' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0B50+1EF30B50 CA00
                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... ocloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/xr7fy5iw04lk8scp72jmbgkhhf7rdl6y-vm-run-stage2)
mke2fs 1.47.2 (1-Jan-2025)
Discarding device blocks: done                            
Creating filesystem with 101376 1k blocks and 25376 inodes
Filesystem UUID: aa913872-1cb0-41b4-9f99-6eda95b42e80
Superblock backups stored on blocks: 
        8193, 24577, 40961, 57345, 73729

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (4096 blocks): done
Writing superblocks and filesystem accounting information: done 

tune2fs 1.47.2 (1-Jan-2025)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
/nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/bin/grub-install: error: /nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/lib/grub/i386-ieee1275/modinfo.sh doesn't exist. Please specify --target or --directory.
[    0.915229] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    0.916340] CPU: 16 UID: 0 PID: 1 Comm: xr7fy5iw04lk8sc Not tainted 6.12.36 #1-NixOS
[    0.917417] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
[    0.918683] Call Trace:
[    0.918842]  <TASK>
[    0.918989]  dump_stack_lvl+0x63/0x90
[    0.919230]  panic+0x118/0x2db
[    0.919427]  do_exit.cold+0x15/0x15
[    0.919645]  ? count_memcg_events.constprop.0+0x1e/0x40
[    0.919971]  ? handle_mm_fault+0x1c9/0x2d0
[    0.920234]  do_group_exit+0x38/0x90
[    0.920481]  __x64_sys_exit_group+0x1c/0x20
[    0.920748]  x64_sys_call+0x161c/0x1620
[    0.921000]  do_syscall_64+0xb7/0x210
[    0.921255]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    0.921689] RIP: 0033:0x7f68586eabfd
[    0.921936] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 05 f2 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
[    0.923087] RSP: 002b:00007ffea44392c8 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    0.923554] RAX: ffffffffffffffda RBX: 00007f68587fbfa8 RCX: 00007f68586eabfd
[    0.923995] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    0.924431] RBP: 00007ffea4439320 R08: 0000000000000000 R09: 0000000000000000
[    0.924935] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    0.925410] R13: 0000000000000001 R14: 00007f68587fa680 R15: 00007f68587fbfc0
[    0.925850]  </TASK>
[    0.926264] Kernel Offset: 0x34400000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    0.926918] Rebooting in 1 seconds..
copying 0 paths...
Formatting '/build/qimage', fmt=raw size=104857600
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for '/build/qimage' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0B50+1EF30B50 CA00
                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... ocloading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/xr7fy5iw04lk8scp72jmbgkhhf7rdl6y-vm-run-stage2)
copying 0 paths...
Formatting '/build/qimage', fmt=raw size=104857600
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:16:59Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
[2025-07-07T11:16:59Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for '/build/qimage' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0B50+1EF30B50 CA00
                                                                               


Booting from ROM...
copying 0 paths...
Formatting '/build/qimage', fmt=raw size=104857600
[2025-07-07T11:17:00Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:17:00Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:17:00Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:17:00Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:17:00Z INFO  virtiofsd] Client connected, servicing requests
[2025-07-07T11:17:00Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for '/build/qimage' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0B50+1EF30B50 CA00
                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... ocloading kernel modules...
copying 0 paths...
mke2fs 1.47.2 (1-Jan-2025)
Discarding device blocks: done                            
Creating filesystem with 101376 1k blocks and 25376 inodes
Filesystem UUID: 7a89eaa0-f760-47b4-99cc-0d58f0cb0ca2
Superblock backups stored on blocks: 
        8193, 24577, 40961, 57345, 73729

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (4096 blocks): done
Writing superblocks and filesystem accounting information: done 

Formatting '/build/qimage', fmt=raw size=104857600
[2025-07-07T11:17:00Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:17:00Z INFO  virtiofsd] Waiting for vhost-user socket connection...
[2025-07-07T11:17:00Z WARN  virtiofsd::limits] Failure when trying to set the limit to 1000000, the hard limit (524288) of open file descriptors is used instead.
[2025-07-07T11:17:00Z INFO  virtiofsd] Waiting for vhost-user socket connection...
tune2fs 1.47.2 (1-Jan-2025)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
[2025-07-07T11:17:00Z INFO  virtiofsd] Client connected, servicing requests
[2025-07-07T11:17:00Z INFO  virtiofsd] Client connected, servicing requests
WARNING: Image format was not specified for '/build/qimage' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/xr7fy5iw04lk8scp72jmbgkhhf7rdl6y-vm-run-stage2)
/nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/bin/grub-install: error: /nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/lib/grub/i386-ieee1275/modinfo.sh doesn't exist. Please specify --target or --directory.
cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1EFD0B50+1EF30B50 CA00
[    0.975497] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    0.976702] CPU: 3 UID: 0 PID: 1 Comm: xr7fy5iw04lk8sc Not tainted 6.12.36 #1-NixOS
[    0.977839] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
                                                                               


[    0.979522] Call Trace:
[    0.979899]  <TASK>
[    0.980240]  dump_stack_lvl+0x63/0x90
[    0.980811]  panic+0x118/0x2db
[    0.981306]  do_exit.cold+0x15/0x15
[    0.981837]  ? count_memcg_events.constprop.0+0x1e/0x40
[    0.982783]  ? handle_mm_fault+0x1c9/0x2d0
[    0.983416]  do_group_exit+0x38/0x90
[    0.983964]  __x64_sys_exit_group+0x1c/0x20
[    0.984587]  x64_sys_call+0x161c/0x1620
[    0.985166]  do_syscall_64+0xb7/0x210
Booting from ROM...
[    0.985725]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    0.986475] RIP: 0033:0x7ff65d6eabfd
[    0.986987] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 05 f2 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
[    0.989632] RSP: 002b:00007ffdda3c72d8 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    0.990709] RAX: ffffffffffffffda RBX: 00007ff65d7fbfa8 RCX: 00007ff65d6eabfd
[    0.991719] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    0.992720] RBP: 00007ffdda3c7330 R08: 0000000000000000 R09: 0000000000000000
[    0.993727] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    0.994742] R13: 0000000000000001 R14: 00007ff65d7fa680 R15: 00007ff65d7fbfc0
[    0.995758]  </TASK>
[    0.996416] Kernel Offset: 0xc600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    0.997898] Rebooting in 1 seconds..
loading kernel modules...isable)... ock
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/xr7fy5iw04lk8scp72jmbgkhhf7rdl6y-vm-run-stage2)
mke2fs 1.47.2 (1-Jan-2025)
Discarding device blocks: done                            
Creating filesystem with 101376 1k blocks and 25376 inodes
Filesystem UUID: 68847445-ac26-4b2d-a7b9-d002e41a1ade
Superblock backups stored on blocks: 
        8193, 24577, 40961, 57345, 73729

Allocating group tables: done                            
Writing inode tables: done                            
Creating journal (4096 blocks): done
Writing superblocks and filesystem accounting information: done 

tune2fs 1.47.2 (1-Jan-2025)
Setting maximal mount count to -1
Setting interval between checks to 0 seconds
loading kernel modules...isable)... ock
/nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/bin/grub-install: error: /nix/store/m6lrdwzlky7crqv99iixsar0dcn892y8-grub-2.12/lib/grub/i386-ieee1275/modinfo.sh doesn't exist. Please specify --target or --directory.
[    1.111925] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
[    1.113080] CPU: 18 UID: 0 PID: 1 Comm: xr7fy5iw04lk8sc Not tainted 6.12.36 #1-NixOS
[    1.114334] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
[    1.116032] Call Trace:
[    1.116379]  <TASK>
[    1.116669]  dump_stack_lvl+0x63/0x90
[    1.117562]  panic+0x118/0x2db
[    1.118223]  do_exit.cold+0x15/0x15
[    1.119134]  ? count_memcg_events.constprop.0+0x1e/0x40
[    1.120229]  ? handle_mm_fault+0x1c9/0x2d0
[    1.120907]  do_group_exit+0x38/0x90
[    1.121627]  __x64_sys_exit_group+0x1c/0x20
[    1.122141]  x64_sys_call+0x161c/0x1620
[    1.122390]  do_syscall_64+0xb7/0x210
[    1.122694]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[    1.123120] RIP: 0033:0x7faffd0eabfd
[    1.123384] Code: 45 31 c0 45 31 d2 45 31 db c3 0f 1f 00 f3 0f 1e fa 48 8b 35 05 f2 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
[    1.124867] RSP: 002b:00007ffd12100ed8 EFLAGS: 00000246 ORIG_RAX: 00000000000000e7
[    1.125719] RAX: ffffffffffffffda RBX: 00007faffd1fbfa8 RCX: 00007faffd0eabfd
[    1.126758] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
[    1.127446] RBP: 00007ffd12100f30 R08: 0000000000000000 R09: 0000000000000000
[    1.127947] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000001
[    1.128383] R13: 0000000000000001 R14: 00007faffd1fa680 R15: 00007faffd1fbfc0
[    1.128970]  </TASK>
[    1.129447] Kernel Offset: 0x36000000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
[    1.130138] Rebooting in 1 seconds..
[2025-07-07T11:17:01Z INFO  virtiofsd] Client disconnected, shutting down
[2025-07-07T11:17:01Z INFO  virtiofsd] Client disconnected, shutting down
Virtual machine didn't produce an exit code.
```
This is current `origin/master` with this commit cherry-picked on top, as I didn't want to eat all the rebuilds.

It unfortunately also already crashes without your commit cherry-picked, so this probably requires manual testing, and ideally getting the tests fixed too.
