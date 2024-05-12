From: "skumagai" <skumagai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Sun, 12 May 2024 19:55:16 +0000
Message-ID: <293017.c2106357845@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2106357845
X-GitHub-Login: skumagai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'd like to see this gets merged.
How can I help (with very limited Nix knowledge)?

In the meantime, I was able to build tuxedo-drivers with a package from this PR up to v4.4.1.
Then, builds failed with v4.4.2 and v4.4.3.
Looking at the upstream's commit history, they [started to pass `$(MAKEFLAGS)` in several places in `Makefile`](https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/commit/bdcebd30983c3f7b2d15e8e26441d33bc5777dfe).

The error I'm getting is:
```
error: builder for '/nix/store/ydsmq173pmsd18shv3njs8mwx3rfsr71-tuxedo-drivers-6.8.9-4.4.2.drv' failed with exit code 2;
       last 10 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash O=\$\(buildRoot\) CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld ARCH=x86_64 KERNELRELEASE=6.8.9 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2
       > make -C /nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build M=/build/source  -- INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build KERNELRELEASE=6.8.9 ARCH=x86_64 HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc O=$$(buildRoot) SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash modules
       > /nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash: -c: line 1: syntax error near unexpected token `('
       > /nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash: -c: line 1: `make -C /nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build M=/build/source  -- INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build KERNELRELEASE=6.8.9 ARCH=x86_64 HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc O=$$(buildRoot) SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash modules'
       > make: *** [Makefile:29: all] Error 2
       For full logs, run 'nix log /nix/store/ydsmq173pmsd18shv3njs8mwx3rfsr71-tuxedo-drivers-6.8.9-4.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/4ndmh3p95advjmcnklqnyihhm4w09jad-linux-6.8.9-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xglvy4scbrpi194p8vw61s4sjr1jl6by-nixos-system-mylaptop-24.05.20240509.f1010e0.drv' failed to build
```
Output of `nix log (snip)`:
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ydsmq173pmsd18shv3njs8mwx3rfsr71-tuxedo-drivers-6.8.9-4.4.2.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/df1ih6y7cwh9b20msi3x9h0s12n63h3a-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash O=\$\(buildRoot\) CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld ARCH=x86_64 KERNELRELEASE=6.8.9 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2
make -C /nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build M=/build/source  -- INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build KERNELRELEASE=6.8.9 ARCH=x86_64 HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc O=$$(buildRoot) SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash modules
/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash: -c: line 1: syntax error near unexpected token `('
/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash: -c: line 1: `make -C /nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build M=/build/source  -- INSTALL_MOD_PATH=/nix/store/zkb618qlyzlyjxrk5pw837xdfxjw3scs-tuxedo-drivers-6.8.9-4.4.2 KDIR=/nix/store/l88l8sfks132lqp8q3zdmm864q3hbv9k-linux-6.8.9-dev/lib/modules/6.8.9/build KERNELRELEASE=6.8.9 ARCH=x86_64 HOSTLD=/nix/store/2vkh4388dshscjx942dqvgsl24hnkkq9-binutils-wrapper-2.41/bin/ld HOSTCC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc CC=/nix/store/8mjb3ziimfi3rki71q4s0916xkm4cm5p-gcc-wrapper-13.2.0/bin/cc O=$$(buildRoot) SHELL=/nix/store/h3bhzvz9ipglcybbcvkxvm4vg9lwvqg4-bash-5.2p26/bin/bash modules'
make: *** [Makefile:29: all] Error 2
```

On a flake-based NixOS with `nixpkgs.url` in the inputs set to "github:nixos/nixpkgs/nixos-unstable".
