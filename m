From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xanmod_stable fails to build with ZFS support.
Date: Sun, 01 Sep 2024 09:11:56 +0000
Message-ID: <338764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338764
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm using NixOS (24.05), and attempting to rebuild, but ran into an issue with ZFS and Xanmod.

My configuration is: 

```nix
boot.kernelPackages = pkgs.linuxPackages_xanmod_stable
boot.extraModulePackages = with config.boot.kernelPackages; [ zfs ];
```

The stack trace is below:

```
$ sudo nixos-rebuild boot --option builders '' && exit
building the system configuration...
error: builder for '/nix/store/k5ya2qhsvrrqcpp1zl4yiq6d6fy7d1q3-zfs-kernel-2.2.4-6.10.5.drv' failed with exit code 1;
       last 10 log lines:
       > checking whether blk_queue_write_cache() is GPL-only... yes
       > checking whether blk_queue_max_hw_sectors() is available... configure: error:
       >    *** None of the expected "blk_queue_max_hw_sectors" interfaces were detected.
       >  *** This may be because your kernel version is newer than what is
       >      *** supported, or you are using a patched custom kernel with
       >   *** incompatible modifications.
       >        ***
       >    *** ZFS Version: zfs-2.2.4-1
       >   *** Compatible Kernels: 3.10 - 6.8
       >
       For full logs, run 'nix log /nix/store/k5ya2qhsvrrqcpp1zl4yiq6d6fy7d1q3-zfs-kernel-2.2.4-6.10.5.drv'.
error: 1 dependencies of derivation '/nix/store/1fia7sqwwz02212ndv6cyxakw28kdbcn-linux-6.10.5-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibn52jj32yn2w7k7chn8skf1zh8dcqwx-nixos-system-MORPHEUS-LINUX-24.05.20240830.6e99f2a.drv' failed to build
```

I would rather use xanmod_stable, because I need this NixOS machine to be relatively stable.

I've tried using `xanmod_latest`, with the same issue.

Please do let me know if further details are required.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338764
