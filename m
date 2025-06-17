From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: update to ruby 3.4 to fix missing extensions warnings
Date: Tue, 17 Jun 2025 03:38:18 +0000
Message-ID: <416788.c2978817300@nixpkgs.nixlore.dev>
In-Reply-To: <416788@nixpkgs.nixlore.dev>
References: <416788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416788#issuecomment-2978817300
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416788 --skip-package-regex .*libre.*`
Commit: `3582bb356a01d79de7233949a8dcccd1dbdc84d8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_15.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)

  :white_check_mark: 20 packages built:

- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_13.prl-tools
- linuxPackages_6_13_hardened.prl-tools (linuxKernel.packages.linux_6_13_hardened.prl-tools)
- linuxKernel.packages.linux_6_14.prl-tools
- linuxPackages_6_14_hardened.prl-tools (linuxKernel.packages.linux_6_14_hardened.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages_ham.prl-tools (linuxKernel.packages.linux_ham.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools, linuxPackages_xanmod_stable.prl-tools)
- timetrap

---

Error logs: `x86_64-linux`

linuxPackages_latest.prl-tools
<pre>      |         ^~~~~~~~~~~~~~~~~~~~
In function 'cancel_timeout',
    inlined from 'freeze_write' at prl_fs_freeze.c:253:5:
/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/source/include/linux/workqueue.h:765:9: warning: call to '__warn_flushing_systemwide_wq' declared with attribute warning: Please avoid flushing system-wide workqueues. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wattribute-warning-Wattribute-warning8;;]
  765 |         __warn_flushing_systemwide_wq();                                \
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prl_fs_freeze.c:192:9: note: in expansion of macro 'flush_scheduled_work'
  192 |         flush_scheduled_work();
      |         ^~~~~~~~~~~~~~~~~~~~
prl_fs_freeze.o: error: objtool: init_module(): Magic init_module() function name is deprecated, use module_init(fn) instead
make[5]: *** [/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/source/scripts/Makefile.build:203: prl_fs_freeze.o] Error 255
make[5]: *** Deleting file 'prl_fs_freeze.o'
make[4]: *** [/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/prl-tools-build/kmods/prl_fs_freeze/Snapshot/Guest/Linux/prl_freeze'
make[2]: *** [/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/xs5cccc0mdlym0p3a4kilrkf4ggqiv4z-linux-6.15.2-dev/lib/modules/6.15.2/build'
make[1]: *** [Makefile:20: modules] Error 2
make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_fs_freeze/Snapshot/Guest/Linux/prl_freeze'
make: *** [Makefile.kmods:68: compile] Error 2</pre>

linuxPackages_zen.prl-tools
<pre>      |         ^~~~~~~~~~~~~~~~~~~~
In function 'cancel_timeout',
    inlined from 'freeze_write' at prl_fs_freeze.c:253:5:
/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/include/linux/workqueue.h:765:9: warning: call to '__warn_flushing_systemwide_wq' declared with attribute warning: Please avoid flushing system-wide workqueues. [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wattribute-warning-Wattribute-warning8;;]
  765 |         __warn_flushing_systemwide_wq();                                \
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
prl_fs_freeze.c:192:9: note: in expansion of macro 'flush_scheduled_work'
  192 |         flush_scheduled_work();
      |         ^~~~~~~~~~~~~~~~~~~~
prl_fs_freeze.o: error: objtool: init_module(): Magic init_module() function name is deprecated, use module_init(fn) instead
make[5]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/scripts/Makefile.build:203: prl_fs_freeze.o] Error 255
make[5]: *** Deleting file 'prl_fs_freeze.o'
make[4]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:2001: .] Error 2
make[3]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/prl-tools-build/kmods/prl_fs_freeze/Snapshot/Guest/Linux/prl_freeze'
make[2]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/build'
make[1]: *** [Makefile:20: modules] Error 2
make[1]: Leaving directory '/build/prl-tools-build/kmods/prl_fs_freeze/Snapshot/Guest/Linux/prl_freeze'
make: *** [Makefile.kmods:68: compile] Error 2</pre>
