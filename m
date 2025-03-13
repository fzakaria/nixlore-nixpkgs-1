From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Thu, 13 Mar 2025 08:47:12 +0000
Message-ID: <386368.c2720430163@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2720430163
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue:
```
Traceback (most recent call last):
  File "/nix/store/0pl0q8pqqn00z7s6k2aphqy86d6zzvza-limine-install.py", line 409, in <module>
    main()
  File "/nix/store/0pl0q8pqqn00z7s6k2aphqy86d6zzvza-limine-install.py", line 362, in main
    efi_partition = find_mounted_device(config('efiMountPoint'))
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0pl0q8pqqn00z7s6k2aphqy86d6zzvza-limine-install.py", line 194, in find_mounted_device
    assert len(devices) == 1
           ^^^^^^^^^^^^^^^^^
AssertionError
```
Opening up a python repl:
```
>>> [x for x in psutil.disk_partitions(all=True) if x.mountpoint == "/boot"]
[sdiskpart(device='systemd-1', mountpoint='/boot', fstype='autofs', opts='rw,relatime,fd=200,pgrp=1,timeout=0,minproto=5,maxproto=5,direct,pipe_ino=20572'), sdiskpart(device='/dev/nvme0n1p1', mountpoint='/boot', fstype='vfat', opts='rw,relatime,fmask=0077,dmask=0077,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro')]
```
It looks like it's finding both systemd's mount entry and fstab's, and then panics because it only expected the latter.
