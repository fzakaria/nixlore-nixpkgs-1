From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxPackages_testing.broadcom-sta
Date: Tue, 25 Mar 2025 02:40:31 +0000
Message-ID: <392949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392949
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

Build linuxPackages_testing  (linux 6.14) with broadcom-sta and the wl kernel module

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
brush$ sudo nixos-rebuild switch --flake .#macbookair71 --upgrade
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/3iync2n1kdkbhrkw6ac8lz34vrmp4hhc-broadcom-sta-6.30.223.271-6.14.drv' failed with exit code 2;
       last 25 log lines:
       >                  from /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/umh.h:4,
       >                  from /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/kmod.h:9,
       >                  from /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/module.h:17,
       >                  from ././src/include/linuxver.h:40,
       >                  from src/wl/sys/wl_linux.c:27:
       > src/wl/sys/wl_linux.c: In function 'wl_down':
       > /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/include/linux/workqueue.h:765:9: warning: call to '__warn_flushing_systemwide_wq' declared with attribute warning: Please avoid flushing system-wide workqueues. []
       >   765 |         __warn_flushing_systemwide_wq();                                \
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/wl/sys/wl_linux.c:1499:25: note: in expansion of macro 'flush_scheduled_work'
       >  1499 |                         flush_scheduled_work();
       >       |                         ^~~~~~~~~~~~~~~~~~~~
       >   CC [M]  src/wl/sys/wl_iw.o
       >   CC [M]  src/wl/sys/wl_cfg80211_hybrid.o
       > src/wl/sys/wl_cfg80211_hybrid.c:1898:25: error: initialization of 'int (*)(struct wiphy *, struct wireless_dev *, unsigned int,  int *)' from incompatible pointer type 's32 (*)(struct wiphy *, struct wireless_dev *, s32 *)' {aka 'int (*)(struct wiphy *, struct wireless_dev *, int *)'} []
       >  1898 |         .get_tx_power = wl_cfg80211_get_tx_power,
       >       |                         ^~~~~~~~~~~~~~~~~~~~~~~~
       > src/wl/sys/wl_cfg80211_hybrid.c:1898:25: note: (near initialization for 'wl_cfg80211_ops.get_tx_power')
       > make[4]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/scripts/Makefile.build:207: src/wl/sys/wl_cfg80211_hybrid.o] Error 1
       > make[3]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:1994: .] Error 2
       > make[2]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/broadcom-sta'
       > make[1]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/build'
       > make: *** [Makefile:173: all] Error 2
       For full logs, run 'nix log /nix/store/3iync2n1kdkbhrkw6ac8lz34vrmp4hhc-broadcom-sta-6.30.223.271-6.14.drv'.
error: 1 dependencies of derivation '/nix/store/ihnndb83vyr6qbbc9dml4jvg4mbh88dm-linux-6.14-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2fcrdmcc8917cjcn2n938l6hnnm9shb8-nixos-system-nixos-25.05.20250325.33319c3.drv' failed to buil
```

### Additional context

I'm not sure if hydra can reproduce this build failure as the search bar gives a database timeout error: 
```
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%broadcom-sta%', 2='10'] at /nix/store/dcdf80y3y6f1pa4l3r1y0asmy04bgl6m-hydra-0.1.20250216.c3b6e7b/libexec/hydra/lib/Hydra/Controller/Root.pm line 518
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250325.33319c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vsdijys7qrif2rg7i5cb63yqf6k9vgp7-source`


### Notify maintainers

@j0hax 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392949
