From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Mon, 01 Jan 2024 14:01:55 +0000
Message-ID: <269904.c1873340491@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1873340491
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be due to a crash in emscripten. `config.log` excerpt:
```
configure:11072: /nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/bin/emcc -o conftest -g -O2    conftest.c  >&5
cache:INFO: generating system asset: symbol_lists/ca268257111341de6e8b70bd0a7346c535bf441b.json... (this will be cached in "/build/ghc-955520c/emcache.UPgniacZMQ/symbol_lists/ca268257111341de6e8b70bd0a7346c535bf441b.json" for subsequent builds)
cache:INFO:  - ok
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/libstubs.a... (this will be cached in "/build/ghc-955520c/emcache.UPgniacZMQ/sysroot/lib/wasm32-emscripten/libstubs.a" for subsequent builds)
Traceback (most recent call last):
Traceback (most recent call last):
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1609, in <module>
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1609, in <module>
    sys.exit(main(sys.argv))
    sys.exit(main(sys.argv))
             ^^^^^^^^^^^^^^
             ^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1602, in main
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1602, in main
    ret = run(args)
    ret = run(args)
          ^^^^^^^^^
          ^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 638, in run
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 638, in run
    linker_inputs = phase_compile_inputs(options, state, newargs, input_files)
    linker_inputs = phase_compile_inputs(options, state, newargs, input_files)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 974, in phase_compile_inputs
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 974, in phase_compile_inputs
    system_libs.ensure_sysroot()
    system_libs.ensure_sysroot()
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/system_libs.py", line 2428, in ensure_sysroot
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/system_libs.py", line 2428, in ensure_sysroot
    cache.get('sysroot_install.stamp', install_system_headers, what='system headers')
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 157, in get
    cache.get('sysroot_install.stamp', install_system_headers, what='system headers')
    with lock(shortname):
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 137, in __enter__
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 157, in get
    return next(self.gen)
           ^^^^^^^^^^^^^^
    with lock(shortname):
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 61, in lock
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 137, in __enter__
    acquire_cache_lock(reason)
    return next(self.gen)
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 35, in acquire_cache_lock
           ^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 61, in lock
    assert 'EM_CACHE_IS_LOCKED' not in os.environ, f'attempt to lock the cache while a parent process is holding the lock ({reason})'
    acquire_cache_lock(reason)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 35, in acquire_cache_lock
AssertionError: attempt to lock the cache while a parent process is holding the lock (sysroot_install.stamp)
    assert 'EM_CACHE_IS_LOCKED' not in os.environ, f'attempt to lock the cache while a parent process is holding the lock ({reason})'
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: attempt to lock the cache while a parent process is holding the lock (sysroot_install.stamp)
emcc: error: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/bin/emcc -c -O2 -Wall -fno-unroll-loops -g -sSTRICT -Werror -I/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/system/lib/libc/musl/src/include -DNDEBUG ../../../../../nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/system/lib/libc/emscripten_syscall_stubs.c)
configure:11072: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "The Glorious Glasgow Haskell Compilation System"
| #define PACKAGE_TARNAME "ghc-9.9"
| #define PACKAGE_VERSION "9.9"
| #define PACKAGE_STRING "The Glorious Glasgow Haskell Compilation System 9.9"
| #define PACKAGE_BUGREPORT "glasgow-haskell-bugs@haskell.org"
| #define PACKAGE_URL ""
| #define HAVE_STDIO_H 1
| #define HAVE_STDLIB_H 1
| #define HAVE_STRING_H 1
| #define HAVE_INTTYPES_H 1
| #define HAVE_STDINT_H 1
| #define HAVE_STRINGS_H 1
| #define HAVE_SYS_STAT_H 1
| #define HAVE_SYS_TYPES_H 1
| #define HAVE_UNISTD_H 1
| #define HAVE_WCHAR_H 1
| #define STDC_HEADERS 1
| #define _ALL_SOURCE 1
| #define _DARWIN_C_SOURCE 1
| #define _GNU_SOURCE 1
| #define _HPUX_ALT_XOPEN_SOCKET_API 1
| #define _NETBSD_SOURCE 1
| #define _OPENBSD_SOURCE 1
| #define _POSIX_PTHREAD_SEMANTICS 1
| #define __STDC_WANT_IEC_60559_ATTRIBS_EXT__ 1
| #define __STDC_WANT_IEC_60559_BFP_EXT__ 1
| #define __STDC_WANT_IEC_60559_DFP_EXT__ 1
| #define __STDC_WANT_IEC_60559_FUNCS_EXT__ 1
| #define __STDC_WANT_IEC_60559_TYPES_EXT__ 1
| #define __STDC_WANT_LIB_EXT2__ 1
| #define __STDC_WANT_MATH_SPEC_FUNCS__ 1
| #define _TANDEM_SOURCE 1
| #define __EXTENSIONS__ 1
| #define sUPPORTED_LLVM_VERSION_MIN (13)
| #define sUPPORTED_LLVM_VERSION_MAX (16)
| /* end confdefs.h.  */
| unsigned char a;
| int
| main (void)
| {
| __atomic_fetch_or(&a, 1, __ATOMIC_RELAXED);
|   ;
|   return 0;
| }
configure:11093: /nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/bin/emcc -o conftest -g -O2    conftest.c -latomic >&5
cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/libstubs.a... (this will be cached in "/build/ghc-955520c/emcache.UPgniacZMQ/sysroot/lib/wasm32-emscripten/libstubs.a" for subsequent builds)
Traceback (most recent call last):
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1609, in <module>
    sys.exit(main(sys.argv))
             ^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1602, in main
    ret = run(args)
          ^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 638, in run
    linker_inputs = phase_compile_inputs(options, state, newargs, input_files)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 974, in phase_compile_inputs
    system_libs.ensure_sysroot()
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/system_libs.py", line 2428, in ensure_sysroot
    cache.get('sysroot_install.stamp', install_system_headers, what='system headers')
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 157, in get
    with lock(shortname):
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 61, in lock
    acquire_cache_lock(reason)
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 35, in acquire_cache_lock
    assert 'EM_CACHE_IS_LOCKED' not in os.environ, f'attempt to lock the cache while a parent process is holding the lock ({reason})'
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: attempt to lock the cache while a parent process is holding the lock (sysroot_install.stamp)
Traceback (most recent call last):
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1609, in <module>
    sys.exit(main(sys.argv))
             ^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 1602, in main
    ret = run(args)
          ^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 638, in run
    linker_inputs = phase_compile_inputs(options, state, newargs, input_files)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/emcc.py", line 974, in phase_compile_inputs
    system_libs.ensure_sysroot()
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 81, in inner
    return func(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/system_libs.py", line 2428, in ensure_sysroot
    cache.get('sysroot_install.stamp', install_system_headers, what='system headers')
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 157, in get
    with lock(shortname):
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 61, in lock
    acquire_cache_lock(reason)
  File "/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/tools/cache.py", line 35, in acquire_cache_lock
    assert 'EM_CACHE_IS_LOCKED' not in os.environ, f'attempt to lock the cache while a parent process is holding the lock ({reason})'
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: attempt to lock the cache while a parent process is holding the lock (sysroot_install.stamp)
emcc: error: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/bin/emcc -c -O2 -Wall -fno-unroll-loops -g -sSTRICT -Werror -I/nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/system/lib/libc/musl/src/include -DNDEBUG ../../../../../nix/store/4yx9dfpdx4vkpdj7ss3mnimx9wbfgbha-emscripten-3.1.50/share/emscripten/system/lib/libc/emscripten_syscall_stubs.c)
configure:11093: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "The Glorious Glasgow Haskell Compilation System"
| #define PACKAGE_TARNAME "ghc-9.9"
| #define PACKAGE_VERSION "9.9"
| #define PACKAGE_STRING "The Glorious Glasgow Haskell Compilation System 9.9"
| #define PACKAGE_BUGREPORT "glasgow-haskell-bugs@haskell.org"
| #define PACKAGE_URL ""
| #define HAVE_STDIO_H 1
| #define HAVE_STDLIB_H 1
| #define HAVE_STRING_H 1
| #define HAVE_INTTYPES_H 1
| #define HAVE_STDINT_H 1
| #define HAVE_STRINGS_H 1
| #define HAVE_SYS_STAT_H 1
| #define HAVE_SYS_TYPES_H 1
| #define HAVE_UNISTD_H 1
| #define HAVE_WCHAR_H 1
| #define STDC_HEADERS 1
| #define _ALL_SOURCE 1
| #define _DARWIN_C_SOURCE 1
| #define _GNU_SOURCE 1
| #define _HPUX_ALT_XOPEN_SOCKET_API 1
| #define _NETBSD_SOURCE 1
| #define _OPENBSD_SOURCE 1
| #define _POSIX_PTHREAD_SEMANTICS 1
| #define __STDC_WANT_IEC_60559_ATTRIBS_EXT__ 1
| #define __STDC_WANT_IEC_60559_BFP_EXT__ 1
| #define __STDC_WANT_IEC_60559_DFP_EXT__ 1
| #define __STDC_WANT_IEC_60559_FUNCS_EXT__ 1
| #define __STDC_WANT_IEC_60559_TYPES_EXT__ 1
| #define __STDC_WANT_LIB_EXT2__ 1
| #define __STDC_WANT_MATH_SPEC_FUNCS__ 1
| #define _TANDEM_SOURCE 1
| #define __EXTENSIONS__ 1
| #define sUPPORTED_LLVM_VERSION_MIN (13)
| #define sUPPORTED_LLVM_VERSION_MAX (16)
| /* end confdefs.h.  */
| unsigned char a;
| int
| main (void)
| {
| __atomic_fetch_or(&a, 1, __ATOMIC_RELAXED);
|   ;
|   return 0;
| }
configure:11102: result: failed
configure:11104: error: sub-word-sized atomic operations are not available.
```
