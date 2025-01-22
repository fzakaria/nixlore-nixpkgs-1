From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `linuxKernel.packages.linux_6_13.evdi`
Date: Wed, 22 Jan 2025 20:02:50 +0000
Message-ID: <375917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375917
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
nix-build -A linuxKernel.packages.linux_6_13.evdi 
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix-build -A linuxKernel.packages.linux_6_13.evdi
this derivation will be built:
  /nix/store/00qd15h07r26iqand5mpxhzslibcfk40-evdi-1.14.8.drv
building '/nix/store/00qd15h07r26iqand5mpxhzslibcfk40-evdi-1.14.8.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jklds8jmpxp9likrkj4vb337l9rb652l-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash O=\$\(buildRoot\) ARCH=x86_64 CROSS_COMPILE= KVER=6.13.0 KDIR=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C module -j8 --jobserver-auth=fifo:/build/GMfifo46
CFLAGS="-I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C library -j8 --jobserver-auth=fifo:/build/GMfifo46
CXXFLAGS="-I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare " make -C pyevdi -j8 --jobserver-auth=fifo:/build/GMfifo46
make[1]: Entering directory '/build/source/module'
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
make[1]: Entering directory '/build/source/library'
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
make[1]: Entering directory '/build/source/pyevdi'
make[1]: warning: -j8 forced in submake: resetting jobserver mode.
gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_lib.o evdi_lib.c
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Buffer.cpp
gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_procfs.o evdi_procfs.c
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Card.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c PyEvdi.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Stats.cpp
make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=$PWD
make[2]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
mkdir: cannot create directory '.tmp_88': Permission denied
mkdir: cannot create directory '.tmp_91': Permission denied
mkdir: cannot create directory '.tmp_94': Permission denied
mkdir: cannot create directory '.tmp_97': Permission denied
mkdir: cannot create directory '.tmp_100': Permission denied
mkdir: cannot create directory '.tmp_103': Permission denied
mkdir: cannot create directory '.tmp_106': Permission denied
mkdir: cannot create directory '.tmp_109': Permission denied
mkdir: cannot create directory '.tmp_116': Permission denied
mkdir: cannot create directory '.tmp_119': Permission denied
mkdir: cannot create directory '.tmp_122': Permission denied
mkdir: cannot create directory '.tmp_125': Permission denied
mkdir: cannot create directory '.tmp_128': Permission denied
mkdir: cannot create directory '.tmp_132': Permission denied
mkdir: cannot create directory '.tmp_135': Permission denied
mkdir: cannot create directory '.tmp_138': Permission denied
mkdir: cannot create directory '.tmp_141': Permission denied
mkdir: cannot create directory '.tmp_144': Permission denied
mkdir: cannot create directory '.tmp_147': Permission denied
mkdir: cannot create directory '.tmp_150': Permission denied
mkdir: cannot create directory '.tmp_153': Permission denied
mkdir: cannot create directory '.tmp_156': Permission denied
mkdir: cannot create directory '.tmp_159': Permission denied
mkdir: cannot create directory '.tmp_162': Permission denied
mkdir: cannot create directory '.tmp_165': Permission denied
mkdir: cannot create directory '.tmp_168': Permission denied
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
make[1]: *** [Makefile:87: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:13: module] Error 2
make: *** Waiting for unfinished jobs....
gcc evdi_lib.o evdi_procfs.o -shared -Wl,-soname,libevdi.so.1 -o libevdi.so.1.14.8 -lc -lgcc 
cp libevdi.so.1.14.8 libevdi.so
ln -sf libevdi.so.1.14.8 libevdi.so.1
make[1]: Leaving directory '/build/source/library'
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
make[1]: Leaving directory '/build/source/pyevdi'
error: builder for '/nix/store/00qd15h07r26iqand5mpxhzslibcfk40-evdi-1.14.8.drv' failed with exit code 2;
       last 50 log lines:
       > make[1]: Entering directory '/build/source/pyevdi'
       > make[1]: warning: -j8 forced in submake: resetting jobserver mode.
       > gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_lib.o evdi_lib.c
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Buffer.cpp
       > gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_procfs.o evdi_procfs.c
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Card.cpp
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c PyEvdi.cpp
       > g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Stats.cpp
       > make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=$PWD
       > make[2]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > mkdir: cannot create directory '.tmp_88': Permission denied
       > mkdir: cannot create directory '.tmp_91': Permission denied
       > mkdir: cannot create directory '.tmp_94': Permission denied
       > mkdir: cannot create directory '.tmp_97': Permission denied
       > mkdir: cannot create directory '.tmp_100': Permission denied
       > mkdir: cannot create directory '.tmp_103': Permission denied
       > mkdir: cannot create directory '.tmp_106': Permission denied
       > mkdir: cannot create directory '.tmp_109': Permission denied
       > mkdir: cannot create directory '.tmp_116': Permission denied
       > mkdir: cannot create directory '.tmp_119': Permission denied
       > mkdir: cannot create directory '.tmp_122': Permission denied
       > mkdir: cannot create directory '.tmp_125': Permission denied
       > mkdir: cannot create directory '.tmp_128': Permission denied
       > mkdir: cannot create directory '.tmp_132': Permission denied
       > mkdir: cannot create directory '.tmp_135': Permission denied
       > mkdir: cannot create directory '.tmp_138': Permission denied
       > mkdir: cannot create directory '.tmp_141': Permission denied
       > mkdir: cannot create directory '.tmp_144': Permission denied
       > mkdir: cannot create directory '.tmp_147': Permission denied
       > mkdir: cannot create directory '.tmp_150': Permission denied
       > mkdir: cannot create directory '.tmp_153': Permission denied
       > mkdir: cannot create directory '.tmp_156': Permission denied
       > mkdir: cannot create directory '.tmp_159': Permission denied
       > mkdir: cannot create directory '.tmp_162': Permission denied
       > mkdir: cannot create directory '.tmp_165': Permission denied
       > mkdir: cannot create directory '.tmp_168': Permission denied
       > /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
       > make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > make: *** Waiting for unfinished jobs....
       > gcc evdi_lib.o evdi_procfs.o -shared -Wl,-soname,libevdi.so.1 -o libevdi.so.1.14.8 -lc -lgcc
       > cp libevdi.so.1.14.8 libevdi.so
       > ln -sf libevdi.so.1.14.8 libevdi.so.1
       > make[1]: Leaving directory '/build/source/library'
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > make[1]: Leaving directory '/build/source/pyevdi'
       For full logs, run 'nix log /nix/store/00qd15h07r26iqand5mpxhzslibcfk40-evdi-1.14.8.drv'.
~/C/N/nixpkgs > (~ (no description set) opxopt d734c) ✘
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250121.9e4d519`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - channels(pol): `"nixos"`
 - nixpkgs: `/nix/store/irknf7niks2djxz4csh7sr44wwrs082y-source`



### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/375917
