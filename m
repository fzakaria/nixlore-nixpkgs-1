From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Yazi
Date: Tue, 05 Nov 2024 16:24:23 +0000
Message-ID: <353867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353867
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p yazi

### Build log
```

❯ nix-shell -p yazi

these 2 derivations will be built:
  /nix/store/qqp9cdcplmnxkg1jm8xlvpsnz2kdqxhb-7zz-24.08.drv
  /nix/store/475vicmf9wqbsixqbdz0b6ravpj0iqg2-yazi-0.3.3.drv
building '/nix/store/qqp9cdcplmnxkg1jm8xlvpsnz2kdqxhb-7zz-24.08.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/6rnnj6d0sbn4wq8wyvbiscw3kx3j7ilk-source
source root is source
Running phase: patchPhase
applying patch /nix/store/ndjbnla2z91svc03yyll0q8pxphp77x2-fix-cross-mingw-build.patch
patching file C/7zip_gcc_c.mak
patching file C/7zVersion.rc
patching file C/Util/7zipInstall/resource.rc
patching file C/Util/7zipInstall/resource.rc.rej
patching file C/Util/7zipUninstall/resource.rc
patching file C/Util/7zipUninstall/resource.rc.rej
patching file CPP/7zip/7zip_gcc.mak
patching file CPP/7zip/Crypto/RandGen.cpp
patching file CPP/7zip/GuiCommon.rc
patching file CPP/7zip/UI/FileManager/PanelItemOpen.cpp
patching file CPP/7zip/UI/FileManager/SysIconUtils.h
patching file CPP/Windows/Control/ComboBox.h
patching file CPP/Windows/Control/ImageList.h
patching file CPP/Windows/Control/ListView.h
patching file CPP/Windows/Control/ProgressBar.h
patching file CPP/Windows/SecurityUtils.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash CC=cc
mkdir -p b/g_x64
asmc -nologo -elf64 -DABI_LINUX -Fob/g_x64/ ../../../../Asm/x86/LzmaDecOpt.asm
cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -
cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -
asmc -nologo -elf64 -DABI_LINUX -Fob/g_x64/ ../../../../Asm/x86/7zCrcOpt.asm
/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash: line 1: asmc: command not f
cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -
make: *** [../../7zip_gcc.mak:1310: b/g_x64/LzmaDecOpt.o] Error 127
make: *** Waiting for unfinished jobs....
/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash: line 1: asmc: command not f
make: *** [../../7zip_gcc.mak:1265: b/g_x64/7zCrcOpt.o] Error 127
error: builder for '/nix/store/qqp9cdcplmnxkg1jm8xlvpsnz2kdqxhb-7zz-24.08.drv' failed with ex
       last 25 log lines:
       > patching file CPP/7zip/Crypto/RandGen.cpp
       > patching file CPP/7zip/GuiCommon.rc
       > patching file CPP/7zip/UI/FileManager/PanelItemOpen.cpp
       > patching file CPP/7zip/UI/FileManager/SysIconUtils.h
       > patching file CPP/Windows/Control/ComboBox.h
       > patching file CPP/Windows/Control/ImageList.h
       > patching file CPP/Windows/Control/ListView.h
       > patching file CPP/Windows/Control/ProgressBar.h
       > patching file CPP/Windows/SecurityUtils.h
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j8 SHELL=/nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash CC=cc CXX=c++ DISABLE_RAR_COMPRESS=true
       > mkdir -p b/g_x64
       > asmc -nologo -elf64 -DABI_LINUX -Fob/g_x64/ ../../../../Asm/x86/LzmaDecOpt.asm
       > cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -Wcast-align -Wcomment -Wdiv-by-zero -Wformat-contains-nul -Winit-self -Wint-to-pointer-cast -Wunused -Wunused-macros  -Wbool-compare -Wduplicated-cond  -Waddress-of-packed-member -Wbool-operation -Wcast-align=strict -Wconversion -Wdangling-else -Wduplicated-branches -Wimplicit-fallthrough=5 -Wint-in-bool-context -Wmaybe-uninitialized -Wmisleading-indentation -Wmissing-attributes -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC   -o b/g_x64/7zBuf2.o ../../../../C/7zBuf2.c
       > cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -Wcast-align -Wcomment -Wdiv-by-zero -Wformat-contains-nul -Winit-self -Wint-to-pointer-cast -Wunused -Wunused-macros  -Wbool-compare -Wduplicated-cond  -Waddress-of-packed-member -Wbool-operation -Wcast-align=strict -Wconversion -Wdangling-else -Wduplicated-branches -Wimplicit-fallthrough=5 -Wint-in-bool-context -Wmaybe-uninitialized -Wmisleading-indentation -Wmissing-attributes -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC   -o b/g_x64/7zCrc.o ../../../../C/7zCrc.c
       > asmc -nologo -elf64 -DABI_LINUX -Fob/g_x64/ ../../../../Asm/x86/7zCrcOpt.asm
       > /nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash: line 1: asmc: command not found
       > cc      -O2 -c -Werror -Wall -Wextra -Waddress -Waggressive-loop-optimizations -Wattributes -Wcast-align -Wcomment -Wdiv-by-zero -Wformat-contains-nul -Winit-self -Wint-to-pointer-cast -Wunused -Wunused-macros  -Wbool-compare -Wduplicated-cond  -Waddress-of-packed-member -Wbool-operation -Wcast-align=strict -Wconversion -Wdangling-else -Wduplicated-branches -Wimplicit-fallthrough=5 -Wint-in-bool-context -Wmaybe-uninitialized -Wmisleading-indentation -Wmissing-attributes -DNDEBUG -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC   -o b/g_x64/7zStream.o ../../../../C/7zStream.c
       > make: *** [../../7zip_gcc.mak:1310: b/g_x64/LzmaDecOpt.o] Error 127
       > make: *** Waiting for unfinished jobs....
       > /nix/store/mm0pa3z7kk6jh1i9rkxqxjqmd8h1qpxf-bash-5.2p37/bin/bash: line 1: asmc: command not found
       > make: *** [../../7zip_gcc.mak:1265: b/g_x64/7zCrcOpt.o] Error 127
       For full logs, run 'nix log /nix/store/qqp9cdcplmnxkg1jm8xlvpsnz2kdqxhb-7zz-24.08.drv'.
error: 1 dependencies of derivation '/nix/store/475vicmf9wqbsixqbdz0b6ravpj0iqg2-yazi-0.3.3.drv' failed to build
```
### Additional context

Add any other context about the problem here.

With this update:
```
    • Updated input 'home-manager':
        'github:nix-community/home-manager/1743615b61c7285976f85b303a36cdf88a556503?narHash=sha256-AvCVDswOUM9D368HxYD25RsSKp%2B5o0L0/JHADjLoD38%3D' (2024-11-01)
      → 'github:nix-community/home-manager/8f6ca7855d409aeebe2a582c6fd6b6a8d0bf5661?narHash=sha256-ZFJqIXpvVKvzOVFKWNRDyIyAo%2BGYdmEPaYi1bZB6uf0%3D' (2024-11-03)
    • Updated input 'nixpkgs':
        'github:nixos/nixpkgs/807e9154dcb16384b1b765ebe9cd2bba2ac287fd?narHash=sha256-l253w0XMT8nWHGXuXqyiIC/bMvh1VRszGXgdpQlfhvU%3D' (2024-10-29)
      → 'github:nixos/nixpkgs/7ffd9ae656aec493492b44d0ddfb28e79a1ea25d?narHash=sha256-Dqg6si5CqIzm87sp57j5nTaeBbWhHFaVyG7V6L8k3lY%3D' (2024-11-02)
    • Updated input 'yazi':
        'github:sxyazi/yazi/0baccdc9aaa26bbea458f0b7fcbe7916c8b2c1df?narHash=sha256-flbkUMfCcjyDb/rZF/7laTTOx6UuWwTBzyh4/L1E834%3D' (2024-11-01)
      → 'github:sxyazi/yazi/362fbebcc533ae2efaa4e870e353739b4030be56?narHash=sha256-4DfR4iA1CSfGjwVCxEzUQovas0jyWL%2BG6DJDzem4hEw%3D' (2024-11-03)
```
### Notify maintainers

### Metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353867
