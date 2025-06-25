From: "james007tia" <james007tia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PACKAGENAME: BUG TITLE Kernel updade bug xeon x99
Date: Wed, 25 Jun 2025 16:03:01 +0000
Message-ID: <419946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419946
X-GitHub-Login: james007tia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Running phase: unpackPhase
unpacking source archive /nix/store/138zlkaph6934gi0r94fs7fgajvyq9kd-source
source root is source/src/kernelmod
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
make -C /nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build M=/build/source/src/kernelmod modules
make[1]: Entering directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make[2]: Entering directory '/build/source/src/kernelmod'
  CC [M]  arg_extractor.o
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
arg_extractor.c:13:15: warning: no previous prototype for 'get_arg' []
   13 | unsigned long get_arg(struct pt_regs* regs, int n)
      |               ^~~~~~~
  CC [M]  event_merge.o
event_merge.c: In function 'notify_events':
event_merge.c:23:27: warning: suggest braces around empty body in an 'if' statement []
   23 | #define mpr_log(fmt, ...) ;
      |                           ^
event_merge.c:259:9: note: in expansion of macro 'mpr_log'
  259 |         mpr_log("notify_events\n");
      |         ^~~~~~~
event_merge.c: In function 'check_events':
event_merge.c:294:9: error: implicit declaration of function 'del_timer'; did you mean 'add_timer'? []
  294 |         del_timer(&event_timeout_notify);
      |         ^~~~~~~~~
      |         add_timer
make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: event_merge.o] Error 1
make[3]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source/src/kernelmod'
make[1]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make: *** [Makefile:10: all] Error 2
error: builder for '/nix/store/ll7jb2pl3c2s551w825vpq757cpsz9jd-deepin-anything-module-6.1.9.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/9q40khhkr660652ayimvqir6qp4m2v81-linux-6.15.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/faw5fxa5c4xhzihy063f7ipjvh4dv3wr-nixos-system-nixos-25.05.804570.c7ab75210cb8.drv' failed to build


### Steps to reproduce

bug not update

### Expected behaviour

Running phase: unpackPhase unpacking source archive /nix/store/138zlkaph6934gi0r94fs7fgajvyq9kd-source source root is source/src/kernelmod Running phase: patchPhase Running phase: updateAutotoolsGnuConfigScriptsPhase Running phase: configurePhase no configure script, doing nothing Running phase: buildPhase make -C /nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build M=/build/source/src/kernelmod modules make[1]: Entering directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build' make[2]: Entering directory '/build/source/src/kernelmod'   CC [M]  arg_extractor.o Running phase: patchPhase Running phase: updateAutotoolsGnuConfigScriptsPhase Running phase: glibPreInstallPhase Running phase: glibPreInstallPhase Running phase: glibPreInstallPhase Running phase: installPhase arg_extractor.c:13:15: warning: no previous prototype for 'get_arg' []    13 | unsigned long get_arg(struct pt_regs* regs, int n)       |               ^~~~~~~   CC [M]  event_merge.o event_merge.c: In function 'notify_events': event_merge.c:23:27: warning: suggest braces around empty body in an 'if' statement []    23 | #define mpr_log(fmt, ...) ;       |                           ^ event_merge.c:259:9: note: in expansion of macro 'mpr_log'   259 |         mpr_log("notify_events\n");       |         ^~~~~~~ event_merge.c: In function 'check_events': event_merge.c:294:9: error: implicit declaration of function 'del_timer'; did you mean 'add_timer'? []   294 |         del_timer(&event_timeout_notify);       |         ^~~~~~~~~       |         add_timer make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: event_merge.o] Error 1 make[3]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:2003: .] Error 2 make[2]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2 make[2]: Leaving directory '/build/source/src/kernelmod' make[1]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2 make[1]: Leaving directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build' make: *** [Makefile:10: all] Error 2 error: builder for '/nix/store/ll7jb2pl3c2s551w825vpq757cpsz9jd-deepin-anything-module-6.1.9.drv' failed with exit code 2 error: 1 dependencies of derivation '/nix/store/9q40khhkr660652ayimvqir6qp4m2v81-linux-6.15.3-modules.drv' failed to build error: 1 dependencies of derivation '/nix/store/faw5fxa5c4xhzihy063f7ipjvh4dv3wr-nixos-system-nixos-25.05.804570.c7ab75210cb8.drv' failed to build

### Screenshots

Running phase: unpackPhase
unpacking source archive /nix/store/138zlkaph6934gi0r94fs7fgajvyq9kd-source
source root is source/src/kernelmod
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
make -C /nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build M=/build/source/src/kernelmod modules
make[1]: Entering directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make[2]: Entering directory '/build/source/src/kernelmod'
  CC [M]  arg_extractor.o
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
arg_extractor.c:13:15: warning: no previous prototype for 'get_arg' []
   13 | unsigned long get_arg(struct pt_regs* regs, int n)
      |               ^~~~~~~
  CC [M]  event_merge.o
event_merge.c: In function 'notify_events':
event_merge.c:23:27: warning: suggest braces around empty body in an 'if' statement []
   23 | #define mpr_log(fmt, ...) ;
      |                           ^
event_merge.c:259:9: note: in expansion of macro 'mpr_log'
  259 |         mpr_log("notify_events\n");
      |         ^~~~~~~
event_merge.c: In function 'check_events':
event_merge.c:294:9: error: implicit declaration of function 'del_timer'; did you mean 'add_timer'? []
  294 |         del_timer(&event_timeout_notify);
      |         ^~~~~~~~~
      |         add_timer
make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: event_merge.o] Error 1
make[3]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source/src/kernelmod'
make[1]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make: *** [Makefile:10: all] Error 2
error: builder for '/nix/store/ll7jb2pl3c2s551w825vpq757cpsz9jd-deepin-anything-module-6.1.9.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/9q40khhkr660652ayimvqir6qp4m2v81-linux-6.15.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/faw5fxa5c4xhzihy063f7ipjvh4dv3wr-nixos-system-nixos-25.05.804570.c7ab75210cb8.drv' failed to build


### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Running phase: unpackPhase
unpacking source archive /nix/store/138zlkaph6934gi0r94fs7fgajvyq9kd-source
source root is source/src/kernelmod
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
make -C /nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build M=/build/source/src/kernelmod modules
make[1]: Entering directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make[2]: Entering directory '/build/source/src/kernelmod'
  CC [M]  arg_extractor.o
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
arg_extractor.c:13:15: warning: no previous prototype for 'get_arg' []
   13 | unsigned long get_arg(struct pt_regs* regs, int n)
      |               ^~~~~~~
  CC [M]  event_merge.o
event_merge.c: In function 'notify_events':
event_merge.c:23:27: warning: suggest braces around empty body in an 'if' statement []
   23 | #define mpr_log(fmt, ...) ;
      |                           ^
event_merge.c:259:9: note: in expansion of macro 'mpr_log'
  259 |         mpr_log("notify_events\n");
      |         ^~~~~~~
event_merge.c: In function 'check_events':
event_merge.c:294:9: error: implicit declaration of function 'del_timer'; did you mean 'add_timer'? []
  294 |         del_timer(&event_timeout_notify);
      |         ^~~~~~~~~
      |         add_timer
make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: event_merge.o] Error 1
make[3]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source/src/kernelmod'
make[1]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
make: *** [Makefile:10: all] Error 2
error: builder for '/nix/store/ll7jb2pl3c2s551w825vpq757cpsz9jd-deepin-anything-module-6.1.9.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/9q40khhkr660652ayimvqir6qp4m2v81-linux-6.15.3-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/faw5fxa5c4xhzihy063f7ipjvh4dv3wr-nixos-system-nixos-25.05.804570.c7ab75210cb8.drv' failed to build


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419946
