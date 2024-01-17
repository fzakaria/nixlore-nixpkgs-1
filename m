From: "marcomayer" <marcomayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.2.13 -> 1.3.0
Date: Wed, 17 Jan 2024 07:57:47 +0000
Message-ID: <281155.c1895279516@nixpkgs.nixlore.dev>
In-Reply-To: <281155@nixpkgs.nixlore.dev>
References: <281155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281155#issuecomment-1895279516
X-GitHub-Login: marcomayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this on MacOS since today (linux works fine):

```
error: builder for '/nix/store/8fcjdyiv29a2k4zbc0kn2w7brgvp7xdq-btop-1.2.13.drv' failed with exit code 2;
       last 10 log lines:
       > LDCXXFLAGS :| -pthread -D_FORTIFY_SOURCE=2 -D_GLIBCXX_ASSERTIONS -fexceptions -fstack-clash-protection  -F/nix/store/bz6521203ia6vasgwkc8y8r7y57bllnh-apple-framework-IOKit-11.0.0/Library/Frameworks/ -framework IOKit -framework CoreFoundation -Wno-format-truncation
       > CXXFLAGS   +| $(REQFLAGS) $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)
       > LDFLAGS    +| $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)
       >
       > Building btop++ (v1.2.13) macos arm64
       > Compiling src/btop.cpp
       > clang-16: error: unknown argument: '-ftree-loop-vectorize'
       > clang-16: warning: -framework IOKit: 'linker' input unused [-Wunused-command-line-argument]
       > clang-16: warning: -framework CoreFoundation: 'linker' input unused [-Wunused-command-line-argument]
       > make: *** [Makefile:274: obj/btop.o] Error 1
       For full logs, run 'nix log /nix/store/8fcjdyiv29a2k4zbc0kn2w7brgvp7xdq-btop-1.2.13.drv'.

```

```
nix log /nix/store/8fcjdyiv29a2k4zbc0kn2w7brgvp7xdq-btop-1.2.13.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/8fcjdyiv29a2k4zbc0kn2w7brgvp7xdq-btop-1.2.13.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/7068n74nm3nr7mvx9rszh9c02na2y0n4-source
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
build flags: SHELL=/nix/store/lv74m20f3z7pa60mxm3zsvxldq031qph-bash-5.2-p21/bin/bash
/nix/store/lv74m20f3z7pa60mxm3zsvxldq031qph-bash-5.2-p21/bin/bash: line 1: sysctl: command not found

 ██████╗ ████████╗ ██████╗ ██████╗
 ██╔══██╗╚══██╔══╝██╔═══██╗██╔══██╗   ██╗    ██╗
 ██████╔╝   ██║   ██║   ██║██████╔╝ ██████╗██████╗
 ██╔══██╗   ██║   ██║   ██║██╔═══╝  ╚═██╔═╝╚═██╔═╝
 ██████╔╝   ██║   ╚██████╔╝██║        ╚═╝    ╚═╝
 ╚═════╝    ╚═╝    ╚═════╝ ╚═╝      Makefile v1.5
PLATFORM   ?| macos
ARCH       ?| arm64
CXX        ?| clang++ (16.0.6)
THREADS    :| auto
REQFLAGS   !| -std=c++20
WARNFLAGS  :| -Wall -Wextra -pedantic
OPTFLAGS   :| -O2 -ftree-loop-vectorize -flto=auto
LDCXXFLAGS :| -pthread -D_FORTIFY_SOURCE=2 -D_GLIBCXX_ASSERTIONS -fexceptions -fstack-clash-protection  -F/nix/store/bz6521203ia6vasgwkc8y8r7y57bllnh-apple-framework-IOKit-11.0.0/Library/Frameworks/ -framework IOKit -framework CoreFoundation -Wno-format-t>
CXXFLAGS   +| $(REQFLAGS) $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)
LDFLAGS    +| $(LDCXXFLAGS) $(OPTFLAGS) $(WARNFLAGS)

Building btop++ (v1.2.13) macos arm64
Compiling src/btop.cpp
clang-16: error: unknown argument: '-ftree-loop-vectorize'
clang-16: warning: -framework IOKit: 'linker' input unused [-Wunused-command-line-argument]
clang-16: warning: -framework CoreFoundation: 'linker' input unused [-Wunused-command-line-argument]
make: *** [Makefile:274: obj/btop.o] Error 1
```

Could this be related to the PR?
