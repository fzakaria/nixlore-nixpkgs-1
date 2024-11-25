From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Mon, 25 Nov 2024 07:32:30 +0000
Message-ID: <355122.c2497079513@nixpkgs.nixlore.dev>
In-Reply-To: <355122@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#issuecomment-2497079513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. It fails only on `x86_64-darwin`
```
[  0%] Building CXX object src/ansi-c/CMakeFiles/converter.dir/library/converter.cpp.o
[  0%] Building CXX object src/big-int/CMakeFiles/big-int.dir/bigint-func.cc.o
[  0%] Building CXX object src/ansi-c/CMakeFiles/file_converter.dir/file_converter.cpp.o
[  1%] Building CXX object src/big-int/CMakeFiles/big-int.dir/bigint.cc.o
[  1%] Built target generate_version_cpp
In file included from In file included from /tmp/nix-build-cbmc-6.4.0.drv-1/source/src/ansi-c/file_converter.cpp/tmp/nix-build-cbmc-6.4.0.drv-1/source/src/ansi-c/library/converter.c>
:
In file included from In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/fstream/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16>
:
In file included from In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__locale/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-1>
:
In file included from In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/mutex:191:
/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/mutexIn file included from :/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1>
22In file included from :
/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/shared_ptr.h:22:
In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/allocation_guard.h:14:
In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator_traits.h:14:
In file included from In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/construct_at.h:23:
/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/new/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/allocation_guar>
14:
In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator_traits.h:14:
In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__memory/construct_at.h:23:
    return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
           ~~^
/nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
    return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
           ~~^
[  1%] Linking CXX static library ../../lib/libbig-int.a
1 error generated.
1 error generated.
make[2]: *** [src/ansi-c/CMakeFiles/file_converter.dir/build.make:76: src/ansi-c/CMakeFiles/file_converter.dir/file_converter.cpp.o] Error 1
make[2]: *** [src/ansi-c/CMakeFiles/converter.dir/build.make:76: src/ansi-c/CMakeFiles/converter.dir/library/converter.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1914: src/ansi-c/CMakeFiles/file_converter.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1888: src/ansi-c/CMakeFiles/converter.dir/all] Error 2
[  1%] Built target big-int
make: *** [Makefile:166: all] Error 2
```

Maybe an issue of sdk versions...
@emilazy do you have an idea ?
