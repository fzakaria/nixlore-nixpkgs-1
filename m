From: "636D" <636D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_13.acpi_call.aarch64-linux
Date: Wed, 22 Jan 2025 17:26:27 +0000
Message-ID: <375641.c2607840512@nixpkgs.nixlore.dev>
In-Reply-To: <375641@nixpkgs.nixlore.dev>
References: <375641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375641#issuecomment-2607840512
X-GitHub-Login: 636D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on hardware running unstable. Here's my build error:
**Kernel 6.12.9, NixOS 25.05**


**nixos-rebuild switch**
error: builder for '/nix/store/siail9gziv7jrbnlvvij52bv1csmj0wr-acpi-call-1.2.2-6.13.drv' failed with exit code 2;
       last 25 log lines:
       > mkdir: cannot create directory '.tmp_78': Permission denied
       > mkdir: cannot create directory '.tmp_81': Permission denied
       > mkdir: cannot create directory '.tmp_84': Permission denied
       > mkdir: cannot create directory '.tmp_87': Permission denied
       > mkdir: cannot create directory '.tmp_90': Permission denied
       > mkdir: cannot create directory '.tmp_93': Permission denied
       > mkdir: cannot create directory '.tmp_96': Permission denied
       > mkdir: cannot create directory '.tmp_99': Permission denied
       > mkdir: cannot create directory '.tmp_102': Permission denied
       > mkdir: cannot create directory '.tmp_105': Permission denied
       > mkdir: cannot create directory '.tmp_108': Permission denied
       > mkdir: cannot create directory '.tmp_111': Permission denied
       > mkdir: cannot create directory '.tmp_114': Permission denied
       > mkdir: cannot create directory '.tmp_117': Permission denied
       > mkdir: cannot create directory '.tmp_120': Permission denied
       > mkdir: cannot create directory '.tmp_123': Permission denied
       > mkdir: cannot create directory '.tmp_126': Permission denied
       > mkdir: cannot create directory '.tmp_129': Permission denied
       > mkdir: cannot create directory '.tmp_132': Permission denied
       > mkdir: cannot create directory '.tmp_135': Permission denied
       > mkdir: cannot create directory '.tmp_138': Permission denied
       > /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
       > make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > make: *** [Makefile:8: default] Error 2
       For full logs, run 'nix log /nix/store/siail9gziv7jrbnlvvij52bv1csmj0wr-acpi-call-1.2.2-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/dc3xga3jscmni90wbvvswx9dsa0cxy3x-linux-6.13-modules.drv' failed to build

**nix log /nix/store/siail9gziv7jrbnlvvij52bv1csmj0wr-acpi-call-1.2.2-6.13.drv**
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p03in1vj4azm5245whqv7c1zkw4ypwqr-source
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
build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash O=\$\(buildRoot\) ARCH=x86_64 CROSS_COMPILE= KDIR=/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build
make -C /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build M=/build/source modules
make[1]: Entering directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
mkdir: cannot create directory '.tmp_63': Permission denied
mkdir: cannot create directory '.tmp_66': Permission denied
mkdir: cannot create directory '.tmp_69': Permission denied
mkdir: cannot create directory '.tmp_72': Permission denied
mkdir: cannot create directory '.tmp_75': Permission denied
mkdir: cannot create directory '.tmp_78': Permission denied
mkdir: cannot create directory '.tmp_81': Permission denied
mkdir: cannot create directory '.tmp_84': Permission denied
mkdir: cannot create directory '.tmp_87': Permission denied
mkdir: cannot create directory '.tmp_90': Permission denied
mkdir: cannot create directory '.tmp_93': Permission denied
mkdir: cannot create directory '.tmp_96': Permission denied
mkdir: cannot create directory '.tmp_99': Permission denied
mkdir: cannot create directory '.tmp_102': Permission denied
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
/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
make: *** [Makefile:8: default] Error 2
