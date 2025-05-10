From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `linuxKernel.packages.linux_6_14.evdi`
Date: Sat, 10 May 2025 14:44:04 +0000
Message-ID: <405908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405908
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I tried on unstable, 24.11, and 24.05.
I am getting the same errors as https://github.com/NixOS/nixpkgs/issues/375917 for `kernelPackages = pkgs.linuxPackages_6_14;`, `kernelPackages = pkgs.linuxPackages_latest;` and `evdi-1.14.9`

Overlay forcing use of unstable with kernel 6.14:
```nix
  linuxPackages_latest = prev.linuxPackages_latest.extend (
    kself: ksuper: {
      evdi = channels.unstable.linuxPackages_latest.evdi.override {
        kernel = kself.kernel;
      };
    }
  );
  linuxPackages_6_14 = prev.linuxPackages_6_14.extend (
    kself: ksuper: {
      evdi = channels.unstable.linuxPackages_6_14.evdi.override {
        kernel = kself.kernel;
      };
    }
  );
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/296973930

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yhqcvbw0y3zbd40l741ddl2ld720flc3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/hfgrxxhrzax6n0yp33rxsjq7vzs5w86w-linux-6.14.5-dev/lib/modules/6.14.5/build KVER=6.14.5 KDIR=/nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/build
CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C module -j16 --jobserver-auth=fifo:/build/GMfifo46
CFLAGS="-I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " make -C library -j16 --jobserver-auth=fifo:/build/GMfifo46
CXXFLAGS="-I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare " make -C pyevdi -j16 --jobserver-auth=fifo:/build/GMfifo46
make[1]: Entering directory '/build/source/module'
make[1]: warning: -j16 forced in submake: resetting jobserver mode.
make[1]: Entering directory '/build/source/library'
make[1]: warning: -j16 forced in submake: resetting jobserver mode.
make[1]: Entering directory '/build/source/pyevdi'
make[1]: warning: -j16 forced in submake: resetting jobserver mode.
gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_lib.o evdi_lib.c
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Buffer.cpp
gcc -I../module -std=gnu99 -fPIC -D_FILE_OFFSET_BITS=64 -I../module -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers  $(pkg-config --cflags-only-I libdrm)   -c -o evdi_procfs.o evdi_procfs.c
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Card.cpp
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c PyEvdi.cpp
/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
g++ -I../library $(python3 -m pybind11 --includes) -std=c++20 -fPIC -fvisibility=hidden -I../module -I../library -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare  -c Stats.cpp
/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash: line 1: pkg-config: command not found
make -C /nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/build M=$PWD
make[2]: Entering directory '/nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/build'
mkdir: cannot create directory '.tmp_89': Permission denied
mkdir: cannot create directory '.tmp_92': Permission denied
mkdir: cannot create directory '.tmp_98': Permission denied
mkdir: cannot create directory '.tmp_101': Permission denied
mkdir: cannot create directory '.tmp_105': Permission denied
mkdir: cannot create directory '.tmp_108': Permission denied
mkdir: cannot create directory '.tmp_111': Permission denied
mkdir: cannot create directory '.tmp_114': Permission denied
mkdir: cannot create directory '.tmp_117': Permission denied
mkdir: cannot create directory '.tmp_120': Permission denied
mkdir: cannot create directory '.tmp_123': Permission denied
mkdir: cannot create directory '.tmp_126': Permission denied
mkdir: cannot create directory '.tmp_129': Permission denied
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
mkdir: cannot create directory '.tmp_163': Permission denied
gcc evdi_lib.o evdi_procfs.o -shared -Wl,-soname,libevdi.so.1 -o libevdi.so.1.14.9 -lc -lgcc 
mkdir: cannot create directory '.tmp_167': Permission denied
mkdir: cannot create directory '.tmp_172': Permission denied
mkdir: cannot create directory '.tmp_179': Permission denied
mkdir: cannot create directory '.tmp_182': Permission denied
mkdir: cannot create directory '.tmp_186': Permission denied
mkdir: cannot create directory '.tmp_190': Permission denied
mkdir: cannot create directory '.tmp_194': Permission denied
mkdir: cannot create directory '.tmp_197': Permission denied
cp libevdi.so.1.14.9 libevdi.so
mkdir: cannot create directory '.tmp_200': Permission denied
ln -sf libevdi.so.1.14.9 libevdi.so.1
make[1]: Leaving directory '/build/source/library'
mkdir: cannot create directory '.tmp_205': Permission denied
ln: failed to create symbolic link 'source': Permission denied
make[3]: *** [/nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/source/Makefile:687: outputmakefile] Error 1
make[2]: *** [/nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/source/Makefile:251: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/x7mcrb97hfjjby2bcxq2aphpgwdlp4y3-linux-6.14.5-dev/lib/modules/6.14.5/build'
make[1]: *** [Makefile:87: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:13: module] Error 2
make: *** Waiting for unfinished jobs....
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
make[1]: Leaving directory '/build/source/pyevdi'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 24.11 (Vicuna), 24.11.20250506.1d3aeb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/kylepzak/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@drupol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405908
