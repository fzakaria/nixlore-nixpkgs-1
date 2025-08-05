From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zenpower (linuxPackages_testing)
Date: Tue, 05 Aug 2025 13:48:09 +0000
Message-ID: <423420.c3155302016@nixpkgs.nixlore.dev>
In-Reply-To: <423420@nixpkgs.nixlore.dev>
References: <423420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423420#issuecomment-3155302016
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same build falure with `linuxPackages_latest` on stable. Should the changes in #427517 be backported to 25.05 to fix this?

### Relevant logs
```
error: builder for '/nix/store/z427ckgkwsi10iggpjmbqh7sb818kxdz-zenpower-unstable-2025-02-28.drv' failed with exit code 2;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/32r2xbq9fljvkjfikn5sk2jxjgln3aql-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/bash KERNEL_BUILD=/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build
       > make[1]: Entering directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build'
       > make[2]: Entering directory '/build/source'
       >   CC [M]  zenpower.o
       > zenpower.c:39:10: fatal error: asm/amd_nb.h: No such file or directory
       >    39 | #include <asm/amd_nb.h>
       >       |          ^~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: zenpower.o] Error 1
       > make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/build'
       > make: *** [Makefile:29: modules] Error 2
       For full logs, run:
         nix log /nix/store/z427ckgkwsi10iggpjmbqh7sb818kxdz-zenpower-unstable-2025-02-28.drv
error: 1 dependencies of derivation '/nix/store/mpjjg9agj1g49i2agms0p513nnhafd0i-linux-6.16-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cg68j0ijl6hi0236svyyy6pkx2zha39a-nixos-system-desktop-25.05.20250801.59e6964.drv' failed to build
```
### System Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.05 (Warbler), 25.05.20250724.3ff0e34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source`
