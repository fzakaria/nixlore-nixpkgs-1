From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsCross.mingw32 binaries with C++ fail to run: "libstdc++-6.dll failed to initialize
Date: Mon, 20 May 2024 12:27:44 +0000
Message-ID: <313114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313114
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A "Hello World" program written in C++ and cross-compiled for 32-bit Windows fails to run under wine and Windows. There seems to be an error in libstdc++.dll: "libstdc++-6.dll" failed to initialize, aborting.

The error happens with unstable, but not with 23.11.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Copy the `default.nix` to a directory. It contains a C and a C++ "hello world" example program and builds them with gcc, g++ and with/-out static linking.
```nix
# default.nix
{ lib
, stdenv
}:

let
    isCross = stdenv.buildPlatform != stdenv.hostPlatform;
    extension = lib.optionalString isCross "${stdenv.hostPlatform.extensions.executable}";
in

stdenv.mkDerivation {
  pname = "example";
  version = "0.1.0";

  dontUnpack = true;
  dontConfigure = true;

  buildPhase = ''
    cat > example.c <<'EOF'
    #include <stdio.h>

    int main()
    {
        printf("Hello World\n");
        return 0;
    }
    EOF

    cat > example.cpp <<'EOF'
    #include <iostream>

    int main()
    {
        std::cout << "Hello World\n";
        return 0;
    }
    EOF

    ''${CC}  -Wall -O2 -o example-c example.c
    ''${CXX} -Wall -O2 -o example-cpp example.cpp
    ''${CXX} -Wall -O2 -static-libgcc -o example-cpp-static1 example.cpp
    ''${CXX} -Wall -O2 -static-libstdc++ -o example-cpp-static2 example.cpp
    ''${CXX} -Wall -O2 -static-libgcc -static-libstdc++ -o example-cpp-static3 example.cpp
  '';

  installPhase = ''
    install -Dvt $out/bin example-c*${extension}
  '';
}
```
2. Cross-compile it for 32-bit Windows:
```console
$ nix build -I nixpkgs=https://nixos.org/channels/nixos-23.11/nixexprs.tar.xz \
    --impure --expr '(import <nixpkgs> {}).pkgsCross.mingw32.callPackage ./default.nix {}' \
    --out-link result-w32-23.11
$ ls -l result-w32-23.11/bin/
total 3464
-r-xr-xr-x 1 root root   62560 Jan  1  1970 example-c.exe
-r-xr-xr-x 1 root root   31924 Jan  1  1970 example-cpp.exe
-r-xr-xr-x 1 root root   31924 Jan  1  1970 example-cpp-static1.exe
-r-xr-xr-x 1 root root 1698735 Jan  1  1970 example-cpp-static2.exe
-r-xr-xr-x 1 root root 1701927 Jan  1  1970 example-cpp-static3.exe
lrwxrwxrwx 1 root root     111 Jan  1  1970 libgcc_s_sjlj-1.dll -> ../../7514wdi9ab6k6a8s0f6rfncwp8aa5hy3-i686-w64-mingw32-gcc-12.3.0-lib/i686-w64-mingw32/lib/libgcc_s_sjlj-1.dll
lrwxrwxrwx 1 root root     107 Jan  1  1970 libstdc++-6.dll -> ../../7514wdi9ab6k6a8s0f6rfncwp8aa5hy3-i686-w64-mingw32-gcc-12.3.0-lib/i686-w64-mingw32/lib/libstdc++-6.dll
lrwxrwxrwx 1 root root      93 Jan  1  1970 mcfgthread-12.dll -> ../../rrz5fxfhyr4j68ii2qvi69iw116fj6fv-mcfgthreads-i686-w64-mingw32-git/bin/mcfgthread-12.dll

$ nix build -I nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz \
    --impure --expr '(import <nixpkgs> {}).pkgsCross.mingw32.callPackage ./default.nix {}' \
    --out-link result-w32-unstable
$ ls -l result-w32-unstable/bin/
total 3472
-r-xr-xr-x 1 root root   62026 Jan  1  1970 example-c.exe
-r-xr-xr-x 1 root root   30398 Jan  1  1970 example-cpp.exe
-r-xr-xr-x 1 root root   30398 Jan  1  1970 example-cpp-static1.exe
-r-xr-xr-x 1 root root 1701582 Jan  1  1970 example-cpp-static2.exe
-r-xr-xr-x 1 root root 1705960 Jan  1  1970 example-cpp-static3.exe
lrwxrwxrwx 1 root root     111 Jan  1  1970 libgcc_s_sjlj-1.dll -> ../../g4wa0j975lnpl1gnfd7q8w3igdrfzrwf-i686-w64-mingw32-gcc-13.2.0-lib/i686-w64-mingw32/lib/libgcc_s_sjlj-1.dll
lrwxrwxrwx 1 root root      96 Jan  1  1970 libmcfgthread-1.dll -> ../../vj26h1bjgap1y3pyn2kyhj3xhn3a1ndh-mcfgthread-i686-w64-mingw32-1.6.1/bin/libmcfgthread-1.dll
lrwxrwxrwx 1 root root     107 Jan  1  1970 libstdc++-6.dll -> ../../g4wa0j975lnpl1gnfd7q8w3igdrfzrwf-i686-w64-mingw32-gcc-13.2.0-lib/i686-w64-mingw32/lib/libstdc++-6.dll
```
3. Run the programs in wine:
```console
$ nix-shell -p wine
[nix-shell:/to/my-dir]$ export  WINEPREFIX=$(mktemp -d)
[nix-shell:/to/my-dir]$ winecfg
... sets up wine environment ...

[nix-shell:/to/my-dir]$ wine ./result-w32-23.11/bin/example-c.exe
Hello World

[nix-shell:/to/my-dir]$ wine ./result-w32-23.11/bin/example-cpp.exe
Hello World

[nix-shell:/to/my-dir]$ wine ./result-w32-unstable/bin/example-c.exe
Hello World

[nix-shell:/to/my-dir]$ wine ./result-w32-unstable/bin/example-cpp.exe
0108:err:module:LdrInitializeThunk "libstdc++-6.dll" failed to initialize, aborting
0108:err:module:LdrInitializeThunk Initializing dlls for L"Z:\\to\\my-dir\\result-w32-unstable\\bin\\example-cpp.exe" failed, status c00000fd

[nix-shell:/to/my-dir]$ wine ./result-w32-unstable/bin/example-cpp-static1.exe
0108:err:module:LdrInitializeThunk "libstdc++-6.dll" failed to initialize, aborting
0108:err:module:LdrInitializeThunk Initializing dlls for L"Z:\\to\\my-dir\\result-w32-unstable\\bin\\example-cpp-static1.exe" failed, status c00000fd

[nix-shell:/to/my-dir]$ wine ./result-w32-unstable/bin/example-cpp-static2.exe
wine: Unhandled stack overflow at address 6D0DADB0 (thread 0108), starting debugger...
0108:err:virtual:virtual_setup_exception stack overflow 1156 bytes addr 0x7bc5c467 stack 0x4e0b7c (0x4e0000-0x4e1000-0x6e0000)

[nix-shell:/to/my-dir]$ wine ./result-w32-unstable/bin/example-cpp-static3.exe
wine: Unhandled stack overflow at address 0040BCD0 (thread 0108), starting debugger...
0108:err:virtual:virtual_setup_exception stack overflow 1156 bytes addr 0x7bc5c467 stack 0x4e0b7c (0x4e0000-0x4e1000-0x6e0000)
```
The programs run fine with nixpkgs 23.11. With nixpkgs unstable only the C program runs, while the C++ programs fails to start due to an error in libstdc++. Static linking doesn't solve the problem either.

4. The problem may be in libgcc_s_sjlj-1.dll:
```console
[nix-shell:/to/my-dir]$ winedbg --gdb ./result-w32-unstable/bin/example-cpp.exe
0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
Authorization required, but no authorization protocol specified

0054:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0054:err:winediag:nodrv_CreateWindow L"The explorer process failed to start."
0054:err:systray:initialize_systray Could not create tray window
0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
010c:0110: create process 'Z:\to\my-dir\result-w32-unstable\bin\example-cpp.exe'/00000000 @004013F0 (12288<793>)
010c:0110: create thread I @004013F0
GNU gdb (GDB) 13.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word".
010c:0110: loads DLL C:\windows\system32\ntdll.dll @7BC00000 (630784<3872>)
010c:0110: loads DLL C:\windows\system32\kernel32.dll @7B600000 (335872<17022>)
010c:0110: loads DLL C:\windows\system32\kernelbase.dll @7B000000 (1220608<12886>)
010c:0110: loads DLL Z:\to\my-dir\result-w32-unstable\bin\libstdc++-6.dll @6FE40000 (2110464<24073>)
010c:0110: loads DLL Z:\to\my-dir\result-w32-unstable\bin\libgcc_s_sjlj-1.dll @6D0C0000 (132608<2030>)
010c:0110: loads DLL Z:\to\my-dir\result-w32-unstable\bin\libmcfgthread-1.dll @6AB40000 (28672<781>)
010c:0110: loads DLL C:\windows\system32\msvcrt.dll @65680000 (638976<6087>)
010c:0110: loads DLL C:\windows\system32\tzres.dll @10000000 (0<0>)
0000010c:00000110: unload DLL @10000000
010c:0110: loads DLL C:\windows\system32\tzres.dll @10000000 (0<0>)
0000010c:00000110: unload DLL @10000000
warning: remote target does not support file transfer, attempting to access files from local filesystem.
Reading symbols from /to/my-dir/result-w32-unstable/bin/example-cpp.exe...
(No debugging symbols found in /to/my-dir/result-w32-unstable/bin/example-cpp.exe)
0118:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0118:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
0x6d0db218 in _Unwind_SjLj_Register () from /to/my-dir/result-w32-unstable/bin/libgcc_s_sjlj-1.dll
Wine-gdb> bt
#0  0x6d0db218 in _Unwind_SjLj_Register () from /to/my-dir/result-w32-unstable/bin/libgcc_s_sjlj-1.dll
#1  0x00000000 in ?? ()
Wine-gdb> c
Continuing.
0110:err:module:LdrInitializeThunk "libstdc++-6.dll" failed to initialize, aborting
0110:err:module:LdrInitializeThunk Initializing dlls for L"Z:\\to\\my-dir\\result-w32-unstable\\bin\\example-cpp.exe" failed, status c00000fd
0000010c:00000110: exit process (3221225725)
[Inferior 1 (Remote target) exited with code 030000000375]
Wine-gdb>
```
### Expected behavior

The C++ program should run and output "Hello World".

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.git.fb5daa4c671e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - channels(user1): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313114
