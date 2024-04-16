From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: update
Date: Tue, 16 Apr 2024 07:22:29 +0000
Message-ID: <303303.c2058407988@nixpkgs.nixlore.dev>
In-Reply-To: <303303@nixpkgs.nixlore.dev>
References: <303303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303303#issuecomment-2058407988
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since that update, CLion produces the following build error:

`$ nix log /nix/store/zka4czkfrf60d60h32wpd0n49a7bi379-clion-2024.1.drv`:

excerpt:
```text
error: auto-patchelf could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclrtraceptprovider.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
```
full log:
```text
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/wnmwzfjrdqs8dkfvg23g474kc5xw2zw0-CLion-2024.1.tar.gz
source root is clion-2024.1
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching file plugins/remote-dev-server/bin/launcher.sh
Hunk #1 succeeded at 371 (offset 5 lines).
Hunk #2 succeeded at 603 with fuzz 3 (offset 5 lines).
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cmake
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/ctest
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cpack
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/libdbm.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/restarter
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clangd
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/libclazyPlugin.so.19git
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/llvm-symbolizer
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clazy-standalone
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/libclazyPlugin.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clang-tidy
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdbserver
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdb
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libcharset.so.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libexpat.so.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libz.so.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/spwd.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_asyncio.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_kr.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_ssl.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_datetime.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha1.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/audioop.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/array.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/termios.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_heapq.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_random.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_socket.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/mmap.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_bisect.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/resource.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_opcode.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_blake2.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_decimal.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/xxlimited.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_hashlib.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/syslog.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_multiprocessing.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_elementtree.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_statistics.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/select.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_pickle.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_posixshmem.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_csv.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_cn.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_xxsubinterpreters.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_json.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_jp.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_md5.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha512.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/math.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_xxtestfuzz.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_iso2022.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/parser.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testcapi.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_tw.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_lsprof.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/fcntl.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/grp.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testbuffer.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_struct.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testinternalcapi.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_queue.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testmultiphase.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/unicodedata.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/binascii.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha3.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha256.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/cmath.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_ctypes_test.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_contextvars.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/nis.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libpython3.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libpython3.8.so.1.0
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libinproctrace.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/liblzma.so.5
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libiconv.so.2
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/repair
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/LLDBFrontend
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-server
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-argdumper
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libexpat.so.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblldb.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libz.so.1
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/site-packages/lldb/_lldb.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/spwd.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_asyncio.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_kr.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_ssl.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_datetime.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha1.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/audioop.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/array.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/termios.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_heapq.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_random.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_socket.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/mmap.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_bisect.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/resource.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_opcode.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_blake2.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_decimal.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/xxlimited.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_hashlib.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/syslog.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_multiprocessing.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_elementtree.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_statistics.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/select.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_pickle.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_posixshmem.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_csv.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_cn.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_xxsubinterpreters.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_json.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_jp.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_md5.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha512.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/math.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_xxtestfuzz.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_iso2022.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/parser.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testcapi.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_tw.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_lsprof.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/fcntl.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/grp.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testbuffer.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_struct.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testinternalcapi.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_queue.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testmultiphase.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/unicodedata.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/binascii.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha3.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha256.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/cmath.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_ctypes_test.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_contextvars.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/nis.cpython-38-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libpython3.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libpython3.8.so.1.0
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblldbIntelFeatures.so.17
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libxml2.so.2
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblzma.so.5
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/ninja/linux/x64/ninja
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/remote-dev-server
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/fsnotifier
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_aarch64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_amd64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_x86.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/coveragepy_old/coverage/tracer.cpython-310-x86_64-linux-gnu.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-arm64/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.Debugger.Worker
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.ProcessEnumerator.Worker
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/Rider.Backend
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/clang-format
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/libleveldb.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/libdbgshim.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.IO.Compression.Native.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Native.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Security.Cryptography.Native.OpenSsl.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libmscordaccore.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libclrjit.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libclrgc.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libmscordbi.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Net.Security.Native.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclrtraceptprovider.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libhostpolicy.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Globalization.Native.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclr.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/createdump
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/sos/libsosplugin.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/sos/libsos.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/host/fxr/8.0.1/libhostfxr.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_universal_arm_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_unix_x64_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libjitinterface_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_universal_arm64_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/crossgen2
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_win_x64_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_win_x86_x64.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/dotnet
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/JetBrains.Debugger.Worker
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/JetBrains.ProcessEnumerator.Worker
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/Rider.Backend
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-x64/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-arm/jb_zip_unarchiver
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libHarfBuzzSharp.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers.Rider
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers.Rider
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libmono-profiler-jb.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.Core.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.CoreTransparent.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Common.MemoryMappedStorageApi_v10.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libevent_pipe_timeline_profiler.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/JetBrains.Profiler.PdbServer
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.CoreApi.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Common.MemoryMappedStorageApi.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Dpa.CollectorApi.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/cwm-plugin/quiche-native/linux-x86-64/libquiche.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/platform-ijent-impl/ijent-x86_64-unknown-linux-musl-release
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/platform-ijent-impl/ijent-aarch64-unknown-linux-musl-release
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/async-profiler/amd64/libasyncProfiler.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/async-profiler/aarch64/libasyncProfiler.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/native/linux-x86_64/libsqliteij.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/pty4j/linux/x86-64/libpty.so
shrinking /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/jna/amd64/libjnidispatch.so
checking for references to /build/ in /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/share/cmake-3.28/Modules/Platform/AIX/ExportImportList: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/share/cmake-3.28/Modules/SquishRunTestCase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/share/cmake-3.28/Modules/Internal/CPack/CPack.STGZ_Header.sh.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/share/cmake-3.28/Modules/Compiler/XL-Fortran/cpp: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/share/cmake-3.28/Modules/Squish4RunTestCase.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/.clion.sh-wrapped: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/remote-dev-server.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/remote-dev-server-wrapped.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/jetbrains_client.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gcore: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdb-add-index: interpreter directive changed from "#! /bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/inspect.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/ltedit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_linux_aarch64.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/linux_and_mac/compile_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pycodestyle-2.10.0.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/typeshed/scripts/sync_tensorflow_protobuf_stubs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/typeshed/scripts/generate_proto_stubs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pycodestyle.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/remote-dev-server/bin/launcher.sh.orig: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/remote-dev-server/bin/launcher.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/Rider.Backend.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/runtime-dotnet.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/tools/profiler/dotTrace.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash"
/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/tools/profiler/dotMemory.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
stripping (with command strip and flags -S -p) in  /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/5vp1akv51nisf9p0b9lmf1cm4w6k8313-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/r5sxdrshpkkd6z44j67nkxncbfcspx8a-die-hook/lib'),
          PosixPath('/nix/store/43n2dxi419b1jgv2bq1xg7y6n8k66xpb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0/lib'),
          PosixPath('/nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/9la7flpks9z89djvmmblzzs4fqvhwgzg-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/jsjfmx7r6cpyixxsg7bjl5cy3y8hw7k7-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib'),
          PosixPath('/nix/store/a3mmr5jmrd0sjvmnc9vqvs388ppq1bnf-gcc-13.2.0/lib'),
          PosixPath('/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib'),
          PosixPath('/nix/store/23wj46rlzy1vda0mkh4n33a1bbs294sm-openssl-3.0.13-dev/lib'),
          PosixPath('/nix/store/af81s49bcy6mxr2l1wi59jazm6qflg4a-openssl-3.0.13-bin/lib'),
          PosixPath('/nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib'),
          PosixPath('/nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib'),
          PosixPath('/nix/store/2b3cy4nlnb6wb6y6yrfrmc1lmjx20jsq-musl-1.2.3-dev/lib'),
          PosixPath('/nix/store/a3wznn2ahazybzdscgjxzqf5b5mgdfz9-musl-1.2.3-bin/lib'),
          PosixPath('/nix/store/8m8jkm712pjms96xwliidad77rk7r7f4-musl-1.2.3/lib'),
          PosixPath('/nix/store/5vp1akv51nisf9p0b9lmf1cm4w6k8313-make-shell-wrapper-hook/lib'),
          PosixPath('/nix/store/r5sxdrshpkkd6z44j67nkxncbfcspx8a-die-hook/lib'),
          PosixPath('/nix/store/43n2dxi419b1jgv2bq1xg7y6n8k66xpb-patchelf-0.15.0/lib'),
          PosixPath('/nix/store/ln17rjrvivr9b9306lc8r42mxvq9isyq-unzip-6.0/lib'),
          PosixPath('/nix/store/f6y9129l5bv6i58aah4ikk9khm8xbiji-auto-patchelf-hook/lib'),
          PosixPath('/nix/store/li6hvanskij8agwk8vcjlwisvbjpyi0c-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/9la7flpks9z89djvmmblzzs4fqvhwgzg-update-autotools-gnu-config-scripts-hook/lib'),
          PosixPath('/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh/lib'),
          PosixPath('/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh/lib'),
          PosixPath('/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh/lib'),
          PosixPath('/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh/lib'),
          PosixPath('/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh/lib'),
          PosixPath('/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh/lib'),
          PosixPath('/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh/lib'),
          PosixPath('/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh/lib'),
          PosixPath('/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh/lib'),
          PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
          PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
          PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
          PosixPath('/nix/store/wmknncrif06fqxa16hpdldhixk95nds0-strip.sh/lib'),
          PosixPath('/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/lib'),
          PosixPath('/nix/store/jsjfmx7r6cpyixxsg7bjl5cy3y8hw7k7-binutils-wrapper-2.41/lib'),
          PosixPath('/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib'),
          PosixPath('/nix/store/a3mmr5jmrd0sjvmnc9vqvs388ppq1bnf-gcc-13.2.0/lib'),
          PosixPath('/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib'),
          PosixPath('/nix/store/23wj46rlzy1vda0mkh4n33a1bbs294sm-openssl-3.0.13-dev/lib'),
          PosixPath('/nix/store/af81s49bcy6mxr2l1wi59jazm6qflg4a-openssl-3.0.13-bin/lib'),
          PosixPath('/nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib'),
          PosixPath('/nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib'),
          PosixPath('/nix/store/2b3cy4nlnb6wb6y6yrfrmc1lmjx20jsq-musl-1.2.3-dev/lib'),
          PosixPath('/nix/store/a3wznn2ahazybzdscgjxzqf5b5mgdfz9-musl-1.2.3-bin/lib'),
          PosixPath('/nix/store/8m8jkm712pjms96xwliidad77rk7r7f4-musl-1.2.3/lib')],
 'paths': [PosixPath('/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1')],
 'recursive': True,
 'runtime_dependencies': []}
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/libdbm.so
    libglib-2.0.so.0 -> found: /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib
setting RPATH to: /nix/store/q6jyzkl2f1capj5yc0rq65i0zfm9b82k-glib-2.78.4/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/restarter
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/restarter
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/repair because it is statically linked
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/remote-dev-server
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/remote-dev-server
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/fsnotifier
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/fsnotifier
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cmake
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cmake
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/ctest
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/ctest
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cpack
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/cmake/linux/x64/bin/cpack
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clangd
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clangd
    libclazyPlugin.so.19git -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/libclazyPlugin.so.19git
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/llvm-symbolizer
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/llvm-symbolizer
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clazy-standalone
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clazy-standalone
    libclazyPlugin.so.19git -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/libclazyPlugin.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clang-tidy
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/clang/linux/x64/clang-tidy
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdbserver
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdbserver
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdb
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/bin/gdb
    libexpat.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    liblzma.so.5 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libpython3.8.so.1.0 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libcharset.so.1
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libexpat.so.1
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libz.so.1
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libpython3.so
    libpython3.8.so.1.0 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libpython3.8.so.1.0
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libinproctrace.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/liblzma.so.5
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/libiconv.so.2
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/spwd.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_asyncio.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_kr.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_ssl.cpython-38-x86_64-linux-gnu.so
    libssl.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
    libcrypto.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
setting RPATH to: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_datetime.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha1.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/audioop.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/array.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/termios.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_heapq.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_random.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_socket.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/mmap.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_bisect.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/resource.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so
    libexpat.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_opcode.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_blake2.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_decimal.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/xxlimited.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_hashlib.cpython-38-x86_64-linux-gnu.so
    libcrypto.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
setting RPATH to: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/syslog.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_multiprocessing.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_elementtree.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_statistics.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/select.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_pickle.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_posixshmem.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_csv.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_cn.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_xxsubinterpreters.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_json.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_jp.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_md5.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha512.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/math.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_xxtestfuzz.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_iso2022.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/parser.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
    libcrypt.so.1 -> found: /nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib
setting RPATH to: /nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testcapi.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_codecs_tw.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_lsprof.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so
    liblzma.so.5 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/fcntl.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/grp.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testbuffer.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_struct.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testinternalcapi.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_queue.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testmultiphase.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/unicodedata.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/binascii.cpython-38-x86_64-linux-gnu.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha3.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_sha256.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/cmath.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_ctypes_test.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/_contextvars.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib/python3.8/lib-dynload/nis.cpython-38-x86_64-linux-gnu.so
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/LLDBFrontend
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/LLDBFrontend
    liblldb.so -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-server
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-server
    liblzma.so.5 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb
    liblldb.so -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-argdumper
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/bin/lldb-argdumper
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libexpat.so.1
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblldb.so
    libpython3.8.so.1.0 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libxml2.so.2 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
    liblzma.so.5 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib:/nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libz.so.1
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libpython3.so
    libpython3.8.so.1.0 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libpython3.8.so.1.0
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblldbIntelFeatures.so.17
    liblldb.so -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/libxml2.so.2
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/liblzma.so.5
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/site-packages/lldb/_lldb.so
    liblldb.so -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/spwd.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_asyncio.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_kr.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_ssl.cpython-38-x86_64-linux-gnu.so
    libssl.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
    libcrypto.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
setting RPATH to: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_datetime.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha1.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/audioop.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/array.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/termios.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_heapq.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_random.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_socket.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/mmap.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_bisect.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/resource.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/pyexpat.cpython-38-x86_64-linux-gnu.so
    libexpat.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_opcode.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_blake2.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_decimal.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/xxlimited.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_hashlib.cpython-38-x86_64-linux-gnu.so
    libcrypto.so -> found: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
setting RPATH to: /nix/store/p25ghy7y53lyc834xnw5mrhfq096wa4x-openssl-3.0.13/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/syslog.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_multiprocessing.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_elementtree.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_statistics.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/select.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_pickle.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_posixshmem.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_csv.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_posixsubprocess.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_cn.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_xxsubinterpreters.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_json.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_jp.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_md5.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha512.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/math.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_xxtestfuzz.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/zlib.cpython-38-x86_64-linux-gnu.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_iso2022.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/parser.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_crypt.cpython-38-x86_64-linux-gnu.so
    libcrypt.so.1 -> found: /nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib
setting RPATH to: /nix/store/abia9w5wbdb5indckxh1gxwxcs5mx930-libxcrypt-4.4.36/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testcapi.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_codecs_tw.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_lsprof.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_lzma.cpython-38-x86_64-linux-gnu.so
    liblzma.so.5 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/fcntl.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/grp.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testbuffer.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_struct.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testinternalcapi.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_queue.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testmultiphase.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/unicodedata.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/binascii.cpython-38-x86_64-linux-gnu.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha3.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_sha256.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/cmath.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_ctypes_test.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/_contextvars.cpython-38-x86_64-linux-gnu.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/lldb/linux/x64/lib/python3.8/lib-dynload/nis.cpython-38-x86_64-linux-gnu.so
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/ninja/linux/x64/ninja
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/ninja/linux/x64/ninja
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_aarch64.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_amd64.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_x86.so because its architecture (x86) differs from target (x64)
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/python-ce/helpers/coveragepy_old/coverage/tracer.cpython-310-x86_64-linux-gnu.so
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-arm64/jb_zip_unarchiver because it is statically linked
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm/jb_zip_unarchiver because it is statically linked
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.Debugger.Worker
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.Debugger.Worker
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.ProcessEnumerator.Worker
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/JetBrains.ProcessEnumerator.Worker
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/Rider.Backend
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/Rider.Backend
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/clang-format
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/clang-format
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/libleveldb.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/jb_zip_unarchiver because it is statically linked
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/libdbgshim.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/dotnet
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/dotnet
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.IO.Compression.Native.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Native.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Security.Cryptography.Native.OpenSsl.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libmscordaccore.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libclrjit.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libclrgc.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libmscordbi.so
    libmscordaccore.so -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Net.Security.Native.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclrtraceptprovider.so
    liblttng-ust.so.0 -> not found!
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libhostpolicy.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libSystem.Globalization.Native.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclr.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/createdump
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/createdump
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/sos/libsosplugin.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/sos/libsos.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/host/fxr/8.0.1/libhostfxr.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_universal_arm_x64.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_unix_x64_x64.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libjitinterface_x64.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_universal_arm64_x64.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/crossgen2
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/crossgen2
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_win_x64_x64.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/crossgen2/libclrjit_win_x86_x64.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib:/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/JetBrains.Debugger.Worker because its architecture (AArch64) differs from target (x64)
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/JetBrains.ProcessEnumerator.Worker because its architecture (AArch64) differs from target (x64)
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/Rider.Backend because its architecture (AArch64) differs from target (x64)
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-arm64/jb_zip_unarchiver because it is statically linked
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-x64/jb_zip_unarchiver because it is statically linked
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-musl-arm/jb_zip_unarchiver because it is statically linked
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libHarfBuzzSharp.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
    libfontconfig.so.1 -> not found!
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers.Rider
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers.Rider
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers.Rider because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libmono-profiler-jb.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.Core.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.CoreTransparent.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Common.MemoryMappedStorageApi_v10.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libevent_pipe_timeline_profiler.so
    libz.so.1 -> found: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/bin/gdb/linux/x64/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting interpreter of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/JetBrains.Profiler.PdbServer
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/JetBrains.Profiler.PdbServer
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Profiler.CoreApi.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Common.MemoryMappedStorageApi.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotCommon/DotFiles/linux-x64/libJetBrains.Dpa.CollectorApi.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/cwm-plugin/quiche-native/linux-x86-64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/platform-ijent-impl/ijent-x86_64-unknown-linux-musl-release
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/platform-ijent-impl/ijent-aarch64-unknown-linux-musl-release because it is statically linked
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/async-profiler/amd64/libasyncProfiler.so
    libstdc++.so.6 -> found: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
setting RPATH to: /nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib/lib:/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc/lib
skipping /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/native/linux-x86_64/libsqliteij.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/lib/jna/amd64/libjnidispatch.so
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency liblttng-ust.so.0 wanted by /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/dotnet/shared/Microsoft.NETCore.App/8.0.1/libcoreclrtraceptprovider.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/knn28bv5bp1788al7fwzvfd4lrhvdbwg-clion-2024.1/clion/plugins/clion-radler/dotTrace.dotMemory/DotFiles/linux-x64/libSkiaSharp.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
Anyone else facing that issue with Clion 2024.1? I'm on NixOS 23.11 but consume `pkgsUnstable.clion`. This always worked so far, but now for the first time it's failing.
