From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_4_19: drop
Date: Sat, 21 Sep 2024 19:51:31 +0000
Message-ID: <343283.c2365302113@nixpkgs.nixlore.dev>
In-Reply-To: <343283@nixpkgs.nixlore.dev>
References: <343283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343283#issuecomment-2365302113
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the previous three release notes there is no mention of dropped kernel versions.

I could only find the mention of the drop of 4.9 on 22.11

I feel like it is more important to mention when the default changes than each version dropped since the throw is probably the first and only indicator needed to upgrade.

Search
```
rg -i "(linux|kernel)" nixos/doc/manual/release-notes/rl-2405.section.md
11:- The default kernel package has been updated from 6.1 to 6.6. All supported kernels remain available.
13:- For each supporting version of the Linux kernel, firmware blobs
45:- Cinnamon has been updated to 6.0. Please be aware that the [Wayland session](https://blog.linuxmint.com/?p=4591) is still experimental in this release and could potentially [affect Xorg sessions](https://blog.linuxmint.com/?p=4639). We suggest a reboot when switching between sessions.
80:- [clatd](https://github.com/toreanderson/clatd), a CLAT / SIIT-DC Edge Relay implementation for Linux.
174:- [ryzen-monitor-ng](https://github.com/mann1x/ryzen_monitor_ng), a desktop AMD CPU power monitor and controller, similar to Ryzen Master but for Linux. Available as [programs.ryzen-monitor-ng](#opt-programs.ryzen-monitor-ng.enable).
176:- [ryzen-smu](https://gitlab.com/leogx9r/ryzen_smu), Linux kernel driver to expose the SMU (System Management Unit) for certain AMD Ryzen Processors. Includes the userspace program `monitor_cpu`. Available at [hardward.cpu.amd.ryzen-smu](#opt-hardware.cpu.amd.ryzen-smu.enable).
340:- `inetutils` now has a lower priority to avoid shadowing the commonly-used `util-linux`. If one wishes to restore the default priority, simply use `lib.setPrio 5 inetutils` or override with `meta.priority = 5`.
362:- `linuxPackages_testing_bcachefs` is now fully deprecated by `linuxPackages_latest`, and is therefore no longer available.
545:- `services.redis.vmOverCommit` now defaults to `true` and no longer enforces Transparent Hugepages (THP) to be disabled. Redis only works with THP configured to `madvise` which is the kernel's default.
604:   Support for these features was added in kernel 4.9 and 5.19 and nrext64 was deemed stable in kernel 6.5.
605:   Format your filesystems with `mkfs.xfs -i nrext64=0`, if they need to be readable by GRUB2 before 2.12 or kernels older than 5.19.
642:- `boot.kernel.sysctl."net.core.wmem_max"` changed from a string to an integer because of the addition of a custom merge option (taking the highest value defined to avoid conflicts between 2 services trying to set that value), just as `boot.kernel.sysctl."net.core.rmem_max"` since 22.11.
656:- `drbd` out-of-tree Linux kernel driver has been added in version 9.2.7. With it the DRBD 9.x features can be used instead of the 8.x features provided by the 8.4.11 in-tree driver.
672:- `lxd` has been upgraded to v5.21.x, an LTS release. The LTS release is now the only supported LXD release. Users are encouraged to [migrate to Incus](https://linuxcontainers.org/incus/docs/main/howto/server_migrate_lxd/) for better support on NixOS.
694:- `qt6.qtmultimedia` has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on macOS).
783:- The kernel Yama LSM is now enabled by default, which prevents ptracing
786:  child). Or you can set `boot.kernel.sysctl."kernel.yama.ptrace_scope"` to 0.
```
```
rg -i "(linux|kernel)" nixos/doc/manual/release-notes/rl-2311.section.md
5:NixOS is a Linux distribution, whose set of packages can also be used on other Linux systems and macOS.
221:- `clang-ocl`, `clr`, `composable_kernel`, `hipblas`, `hipcc`, `hip-common`, `hipcub`,
301:- `util-linux` is now supported on Darwin and is no longer an alias to
302:  `unixtools`. Use the `unixtools.util-linux` package for access to the Apple
621:- `linuxPackages_testing_bcachefs` is now soft-deprecated by
622:  `linuxPackages_testing`.
623:  - Please consider changing your NixOS configuration's `boot.kernelPackages`
624:    to `linuxPackages_testing` until a stable kernel with bcachefs support is
697:  following the default in Linux Mint). If you still want Adwaita used, you may
875:- `zfs` was updated from v2.1.x to v2.2.0, [enabling newer kernel support and
995:- [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and
1041:  [opensm](https://github.com/linux-rdma/opensm) systemd-template service,
1042:  instantiated on card guids. The module also adds kernel modules and cli
1307:- The Linux kernel module `msr` (refer to
1308:  [`msr(4)`](https://man7.org/linux/man-pages/man4/msr.4.html)), which provides
```
```
rg -i "(linux|kernel)" nixos/doc/manual/release-notes/rl-2305.section.md
5:NixOS is a Linux distribution, whose set of packages can also be used on other Linux systems and macOS.
17:- The default [Linux Kernel](https://kernel.org/) was updated from version 5.15 to 6.1, see [Kernelnewbies](https://kernelnewbies.org/Linux_6.1) for what has changed. All Kernels currently shown on [kernel.org](https://kernel.org/) are available.
41:- [Cinnamon](https://github.com/linuxmint/Cinnamon) has been updated to version 5.6, see [the pull request](https://github.com/NixOS/nixpkgs/pull/201328#issue-1449910204) for what was changed.
76:- [Deepin Desktop Environment](https://github.com/linuxdeepin/dde), an elegant, easy to use and reliable desktop environment. Available as [services.xserver.desktopManager.deepin](options.html#opt-services.xserver.desktopManager.deepin).
114:- [keyd](https://github.com/rvaiya/keyd), a key remapping daemon for Linux. Available as [services.keyd](#opt-services.keyd.enable).
166:- [v2rayA](https://v2raya.org), a Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel. Available as [services.v2raya](options.html#opt-services.v2raya.enable).
339:- conntrack helper autodetection has been removed from kernels 6.0 and up upstream, and an assertion was added to ensure things don't silently stop working. Migrate your configuration to assign helpers explicitly or use an older LTS kernel branch as a temporary workaround.
347:  - Adjust `console.font` according to preference, though the kernel will generally choose a reasonably sized font
433:- To reduce closure size in `nixos/modules/installer/netboot/netboot-minimal.nix` profile disabled load linux firmwares, pre-installing the complete stdenv and `networking.wireless` service.
437:- NixOS installer ISOs can now be built for `powerpc64le-linux`; see `nixos/modules/installer/sd-card/sd-image-powerpc64le.nix` and [PR 192672](https://github.com/NixOS/nixpkgs/pull/192672).  Hydra does not support this platform, so you must build the binaries yourself.
592:- Nixpkgs now uses [IEEE-standard floating point arithmetic](https://github.com/NixOS/nixpkgs/pull/170215) on `powerpc64le-linux`.
```
