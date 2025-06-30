From: "m5kR10bHxS" <m5kR10bHxS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_15.openrazer
Date: Mon, 30 Jun 2025 21:19:34 +0000
Message-ID: <421344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421344
X-GitHub-Login: m5kR10bHxS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

The v6_15 openrazer kernel module for razergenie fails to build.

To reproduce: Import the razer-mice module (see attached) into configuration.nix and rebuild the system.
[razer-mice.nix.txt](https://github.com/user-attachments/files/20987156/razer-mice.nix.txt)

More context can be found in this reddit post: https://www.reddit.com/r/NixOS/comments/1likea4/compiler_error/

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

When searching for this kernel module, I get the following response: 500 Internal Server Error

### Relevant log output

```console
[gumby@tesla:~/.dotfiles]$ nix flake update
warning: updating lock file '"/home/gumby/.dotfiles/flake.lock"':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/a676066377a2fe7457369dd37c31fd2263b662f4?narHash=sha256-zW/OFnotiz/ndPFdebpo3X0CrbVNf22n4DjN2vxlb58%3D' (2025-06-26)
  → 'github:NixOS/nixpkgs/b43c397f6c213918d6cfe6e3550abfe79b5d1c51?narHash=sha256-1Cu92i1KSPbhPCKxoiVG5qnoRiKTgR5CcGSRyLpOd7Y%3D' (2025-06-29)
• Updated input 'nvf':
    'github:notashelf/nvf/f9ee813a230e1c0ba0e1a13e1747fd1b996f08dc?narHash=sha256-slD1Nzr7SStRhQgC1WmrIsgrgwgRyag2MAxCSrjrxKg%3D' (2025-06-25)
  → 'github:notashelf/nvf/5bad5dd94ce5ea3b40b08d9e6802e69d02198d21?narHash=sha256-Bt7jtmCW72JUPxOIrV73qBTAUOy4qvJXsls2ERDUcGo%3D' (2025-06-29)

[gumby@tesla:~/.dotfiles]$ sudo nixos-rebuild switch --flake .
[sudo] password for gumby: 
building the system configuration...
error: builder for '/nix/store/98gmndppx1j7fr2559v9s42mp97rav5c-openrazer-3.10.1-6.15.4.drv' failed with exit code 2;
       last 25 log lines:
       > build flags: -j4 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/build KERNELDIR=/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/build
       >
       > :: Compiling OpenRazer kernel modules
       > ========================================
       > make -C /nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/build M=/build/source/driver modules
       > make[1]: Entering directory '/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/build'
       > make[2]: Entering directory '/build/source/driver'
       >   CC [M]  razerkbd_driver.o
       >   CC [M]  razercommon.o
       >   CC [M]  razerchromacommon.o
       >   CC [M]  razermouse_driver.o
       > razermouse_driver.c: In function 'razer_mouse_init':
       > razermouse_driver.c:4940:5: error: implicit declaration of function 'hrtimer_init'; did you mean 'hrtimers_init'? []
       >  4940 |     hrtimer_init(&dev->repeat_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
       >       |     ^~~~~~~~~~~~
       >       |     hrtimers_init
       >   CC [M]  razerkraken_driver.o
       > make[4]: *** [/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/source/scripts/Makefile.build:203: razermouse_driver.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source/driver'
       > make[1]: *** [/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/vda5njz5qm6plndwyv8skcfxigb49x4w-linux-6.15.4-dev/lib/modules/6.15.4/build'
       > make: *** [Makefile:38: driver] Error 2
       For full logs, run:
         nix log /nix/store/98gmndppx1j7fr2559v9s42mp97rav5c-openrazer-3.10.1-6.15.4.drv
error: 1 dependencies of derivation '/nix/store/xv6xlp94z8gdhgc2m7i5hn99jgpm83jk-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n0djpjc4gd38qgmgzqy1y0h9qck71bxl-nixos-system-tesla-25.05.20250629.b43c397.drv' failed to build
```

### Additional context

When I search for this package (linuxKernel.packages.linux_6_15.openrazer) in Hydra, I receive: 
500 Internal Server Error
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%linuxKernel.packages.linux_6_15.openrazer%', 2='10'] at /nix/store/xl65jb66k2j2kzh5qjz9sa3f1caaljb1-hydra-0.1.20250624.aa62c7f/libexec/hydra/lib/Hydra/Controller/Root.pm line 518

But, I confess that I have never seen/used Hydra before, so that error message may be due to user error.

### System metadata

[gumby@tesla:~/.dotfiles]$ sudo nix-shell -p nix-info --run "nix-info -m"
[sudo] password for gumby: 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.05 (Warbler), 25.05.20250626.a676066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/i56fkj8igf4wdvm6dglcj3lzi2j1r7pq-source`

### Notify maintainers


Note that there is a similar report for the unstable channel: https://github.com/NixOS/nixpkgs/issues/414604
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421344
