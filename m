From: "QinCai-rui" <QinCai-rui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_13.facetimehd
Date: Fri, 31 Jan 2025 05:08:11 +0000
Message-ID: <378198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378198
X-GitHub-Login: QinCai-rui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Using home manager on NixOS 25.05

with:

` hardware.facetimehd.enable = true;`

in `default.nix`

After running `nh os boot`:
```
--snip--
broadcom-sta> Running phase: updateAutotoolsGnuConfigScriptsPhase
broadcom-sta> Running phase: configurePhase
broadcom-sta> no configure script, doing nothing
broadcom-sta> Running phase: buildPhase
broadcom-sta> build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash KBASE=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0
broadcom-sta> KBUILD_NOPEDANTIC=1 make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=`pwd`
broadcom-sta> make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
broadcom-sta> make[2]: Entering directory '/build/broadcom-sta'
facetimehd> Running phase: unpackPhase
facetimehd> unpacking source archive /nix/store/kww944mkxj846nf6gi63r61yyjm01y5p-source
facetimehd> source root is source
facetimehd> Running phase: patchPhase
facetimehd> Running phase: updateAutotoolsGnuConfigScriptsPhase
facetimehd> Running phase: configurePhase
facetimehd> no configure script, doing nothing
facetimehd> Running phase: buildPhase
facetimehd> build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash KDIR=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
facetimehd> make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=/build/source modules
facetimehd> make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
facetimehd> make[2]: Entering directory '/build/source'
copying path '/nix/store/wgzg6nrmd1f3wiqirj2d8x1a9rxgcv7k-powerdevil-6.2.5' from 'https://cache.nixos.org/'
copying path '/nix/store/ck3i3yi5bld161gn9k7fr7qiaygq1l9j-plasma-pa-6.2.5' from 'https://cache.nixos.org/'
copying path '/nix/store/5vh6frmhcrqa53inaks1pdy842340kij-plasma-browser-integration-6.2.5' from 'https://cache.nixos.org/'
desktops> building '/nix/store/vswxh4pk18bann2577zbn7aipm9jkb0c-desktops.drv'
broadcom-sta> CFG80211 API is prefered for this kernel version
broadcom-sta> Using CFG80211 API
broadcom-sta>   CC [M]  src/shared/linux_osl.o
facetimehd>   CC [M]  fthd_ddr.o
etc-pam-environment> building '/nix/store/8jg5hfna4jb654s82wzh9nphzb0kdl9p-etc-pam-environment.drv'
sddm.conf> building '/nix/store/h1jx8rn16q2pqgxqka2a5kf7jdawng71-sddm.conf.drv'
facetimehd> fthd_ddr.c: In function 'fthd_ddr_verify_mem':
facetimehd> fthd_ddr.c:29:26: error: storage size of 'state' isn't known
facetimehd>    29 |         struct rnd_state state;
facetimehd>       |                          ^~~~~
facetimehd> fthd_ddr.c:31:9: error: implicit declaration of function 'prandom_seed_state' [-Wimplicit-function-declaration]
facetimehd>    31 |         prandom_seed_state(&state, 0x12345678);
facetimehd>       |         ^~~~~~~~~~~~~~~~~~
facetimehd> fthd_ddr.c:34:23: error: implicit declaration of function 'prandom_u32_state' [-Wimplicit-function-declaration]
facetimehd>    34 |                 val = prandom_u32_state(&state);
facetimehd>       |                       ^~~~~~~~~~~~~~~~~
facetimehd> fthd_ddr.c:29:26: warning: unused variable 'state' [-Wunused-variable]
facetimehd>    29 |         struct rnd_state state;
facetimehd>       |                          ^~~~~
facetimehd> make[4]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:194: fthd_ddr.o] Error 1
facetimehd> make[3]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
facetimehd> make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
facetimehd> make[2]: Leaving directory '/build/source'
facetimehd> make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
facetimehd> make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
facetimehd> make: *** [Makefile:12: all] Error 2
set-environment> building '/nix/store/bsnc2g74q9k2wrqs2v06mfw2kvkymy2g-set-environment.drv'
broadcom-sta>   CC [M]  src/wl/sys/wl_linux.o
error: builder for '/nix/store/2320va52mfmpmlil2b4k037w0ayjzmyi-facetimehd-0.6.8.2-6.13.drv' failed with exit code 2;
       last 25 log lines:
       > build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash KDIR=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
       > make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=/build/source modules
       > make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > make[2]: Entering directory '/build/source'
       >   CC [M]  fthd_ddr.o
       > fthd_ddr.c: In function 'fthd_ddr_verify_mem':
       > fthd_ddr.c:29:26: error: storage size of 'state' isn't known
       >    29 |         struct rnd_state state;
       >       |                          ^~~~~
       > fthd_ddr.c:31:9: error: implicit declaration of function 'prandom_seed_state' [-Wimplicit-function-declaration]
       >    31 |         prandom_seed_state(&state, 0x12345678);
       >       |         ^~~~~~~~~~~~~~~~~~
       > fthd_ddr.c:34:23: error: implicit declaration of function 'prandom_u32_state' [-Wimplicit-function-declaration]
       >    34 |                 val = prandom_u32_state(&state);
       >       |                       ^~~~~~~~~~~~~~~~~
       > fthd_ddr.c:29:26: warning: unused variable 'state' [-Wunused-variable]
       >    29 |         struct rnd_state state;
       >       |                          ^~~~~
       > make[4]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:194: fthd_ddr.o] Error 1
       > make[3]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
       > make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > make: *** [Makefile:12: all] Error 2
       For full logs, run 'nix log /nix/store/2320va52mfmpmlil2b4k037w0ayjzmyi-facetimehd-0.6.8.2-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/1j9rznwfhlsc58blxzlrlpfks9snbhs0-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g9g6qwdlyqqc1s0k9c990szasnds4jwa-nixos-system-nixos-25.05.20250126.852ff1d.drv' failed to build
┏━ 1 Errors: 
 ⋮ 
┃        > fthd_ddr.c: In function 'fthd_ddr_verify_mem':
┃        > fthd_ddr.c:29:26: error: storage size of 'state' isn't known
┃        >    29 |         struct rnd_state state;
┃        >       |                          ^~~~~
┃        > fthd_ddr.c:31:9: error: implicit declaration of function 'prandom_seed_state' [-Wimplicit-function-declaration]
┃        >    31 |         prandom_seed_state(&state, 0x12345678);
┃        >       |         ^~~~~~~~~~~~~~~~~~
┃        > fthd_ddr.c:34:23: error: implicit declaration of function 'prandom_u32_state' [-Wimplicit-function-declaration]
┃        >    34 |                 val = prandom_u32_state(&state);
┃        >       |                       ^~~~~~~~~~~~~~~~~
┃        > fthd_ddr.c:29:26: warning: unused variable 'state' [-Wunused-variable]
┃        >    29 |         struct rnd_state state;
┃        >       |                          ^~~~~
┃        > make[4]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:194: fthd_ddr.o] Error 1
┃        > make[3]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
┃        > make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
┃        > make[2]: Leaving directory '/build/source'
┃        > make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
┃        > make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
┃        > make: *** [Makefile:12: all] Error 2
┃        For full logs, run 'nix log /nix/store/2320va52mfmpmlil2b4k037w0ayjzmyi-facetimehd-0.6.8.2-6.13.drv'.
┣━ Dependency Graph:
┃             ┌─ ⏸ dbus-1 waiting for 2 ↓ ⏸
┃          ┌─ ⏸ X-Restart-Triggers-dbus
┃       ┌─ ⏸ unit-dbus.service
┃    ┌─ ⏸ system-units
┃    ├─ ⏸ etc-modprobe.d-firmware.conf
┃    ├─ ⏸ etc-profile waiting for 1 ⏵
┃    ├─ ⏵ set-environment ⏱ 45s
┃ ┌─ ⏸ etc
┃ ├─ ⏸ boot.json waiting for 1 ⚠ 1 ⏵
┃ │     ┌─ ⏸ firmware
┃ │     │  ┌─ ⏵ broadcom-sta-6.30.223.271-6.13 (buildPhase) ⏱ 51s
┃ │     │  ├─ ⚠ facetimehd-0.6.8.2-6.13 failed with exit code 2 after ⏱ 5s in buildPhase
┃ │     ├─ ⏸ linux-6.13-modules
┃ │  ┌─ ⏸ linux-6.13-modules-shrunk
┃ ├─ ⏸ initrd-linux-6.13
┃ ⏸ nixos-system-nixos-25.05.20250126.852ff1d
┣━━━ Builds             │ Downloads          │ Host                                                    
┃    ⏵ 2 │ ✔ 326 │      │     │        │     │ localhost                                               
┃        │       │      │     │ ↓ 1112 │     │ https://cache.nixos.org/                                 
┗━ ∑ ⏵ 2 │ ✔ 326 │ ⏸ 19 │ ↓ 0 │ ↓ 1112 │ ⏸ 2 │ ⚠ Exited after 1 build failures at 11:51:13 after 13m17s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```
Output of `nix log /nix/store/2320va52mfmpmlil2b4k037w0ayjzmyi-facetimehd-0.6.8.2-6.13.drv` is below.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

<https://hydra.nixos.org/build/287360460>

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kww944mkxj846nf6gi63r61yyjm01y5p-source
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
build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash KDIR=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=/build/source modules
make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
make[2]: Entering directory '/build/source'
  CC [M]  fthd_ddr.o
fthd_ddr.c: In function 'fthd_ddr_verify_mem':
fthd_ddr.c:29:26: error: storage size of 'state' isn't known
   29 |         struct rnd_state state;
      |                          ^~~~~
fthd_ddr.c:31:9: error: implicit declaration of function 'prandom_seed_state' [-Wimplicit-function-declaration]
   31 |         prandom_seed_state(&state, 0x12345678);
      |         ^~~~~~~~~~~~~~~~~~
fthd_ddr.c:34:23: error: implicit declaration of function 'prandom_u32_state' [-Wimplicit-function-declaration]
   34 |                 val = prandom_u32_state(&state);
      |                       ^~~~~~~~~~~~~~~~~
fthd_ddr.c:29:26: warning: unused variable 'state' [-Wunused-variable]
   29 |         struct rnd_state state;
      |                          ^~~~~
make[4]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:194: fthd_ddr.o] Error 1
make[3]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
make[2]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
make: *** [Makefile:12: all] Error 2
```
### Additional context

The package has failed to build for me multiple times since Linux 6.13. Before 6.13, it worked perfectly fine except for one time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers

@womfoo @grahamc @kraem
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378198
