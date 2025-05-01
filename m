From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Thu, 01 May 2025 07:54:07 +0000
Message-ID: <403235.c2844303188@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-2844303188
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- sorry about that, is this better?
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fplakwqyvgiywpk6sksp2jlw8jsjzsy8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
+ libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
+ aclocal -I m4
+ autoconf
configure.ac:45: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.ac:45: You should run autoupdate.
m4/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
configure.ac:45: the top level
configure.ac:48: warning: $as_echo is obsolete; use AS_ECHO(["message"]) instead
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
m4/ax_pthread.m4:88: AX_PTHREAD is expanded from...
configure.ac:48: the top level
+ automake --add-missing --copy
configure.ac:43: installing './ar-lib'
configure.ac:26: installing './compile'
configure.ac:23: installing './config.guess'
configure.ac:23: installing './config.sub'
configure.ac:21: installing './install-sh'
configure.ac:21: installing './missing'
Makefile.am: installing './depcomp'
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/z1bida8wdb3xpx37abarh5g3d359yf21-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0 --bindir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/bin --sbindir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/sbin --includedir=/nix/store/mf8lsz26abasp3d2j71hnlvcaqygpfsf-libuv-1.50.0-dev/include --mandir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/share/man --infodir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/share/info --docdir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/share/doc/libuv --libdir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/lib --libexecdir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/libexec --localedir=/nix/store/ayn709n75d2mdmkgjlj5jy439jray8wb-libuv-1.50.0/share/locale
checking for a BSD-compatible install... /nix/store/caw19mzk4z0rrgc1pqxqmswcyqhr2bnf-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/caw19mzk4z0rrgc1pqxqmswcyqhr2bnf-coreutils-9.6/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... yes
checking build system type... aarch64-apple-darwin24.4.0
checking host system type... aarch64-apple-darwin24.4.0
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking whether clang understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of clang... none
checking for clang way to treat warnings as errors... -Werror
checking if clang supports __attribute__(( visibility("default") ))... yes
checking if clang supports -fvisibility=hidden... yes
checking if clang supports -fno-strict-aliasing flag... yes
checking if clang supports -fno-strict-aliasing flag... yes
checking if clang supports -g flag... yes
checking if clang supports -std=gnu89 flag... yes
checking if clang supports -Wall flag... yes
checking if clang supports -Wextra flag... yes
checking if clang supports -Wno-long-long flag... yes
checking if clang supports -Wno-unused-parameter flag... yes
checking if clang supports -Wstrict-prototypes flag... yes
checking the archiver (ar) interface... ar
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/b3541dr9iwzffdzka36ybh7qdz7adiqi-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/5y9f2fdq2zrhyf31wv0224srv7x9i27d-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/5y9f2fdq2zrhyf31wv0224srv7x9i27d-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/5y9f2fdq2zrhyf31wv0224srv7x9i27d-gnugrep-3.11/bin/grep -F
checking for ld used by clang... ld
checking if the linker (ld) is GNU ld... no
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 786432
checking how to convert aarch64-apple-darwin24.4.0 file names to aarch64-apple-darwin24.4.0 format... func_convert_file_noop
checking how to convert aarch64-apple-darwin24.4.0 file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from clang object... ok
checking for sysroot... no
checking for a working dd... /nix/store/caw19mzk4z0rrgc1pqxqmswcyqhr2bnf-coreutils-9.6/bin/dd
checking how to truncate binary pipes... /nix/store/caw19mzk4z0rrgc1pqxqmswcyqhr2bnf-coreutils-9.6/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... no
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -no_fixup_chains linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if clang supports -fno-rtti -fno-exceptions... yes
checking for clang option to produce PIC... -fno-common -DPIC
checking if clang PIC flag -fno-common -DPIC works... yes
checking if clang static flag -static works... no
checking if clang supports -c -o file.o... yes
checking if clang supports -c -o file.o... (cached) yes
checking whether the clang linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin24.4.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether make supports nested variables... (cached) yes
checking how to run the C preprocessor... clang -E
checking for egrep -e... (cached) /nix/store/5y9f2fdq2zrhyf31wv0224srv7x9i27d-gnugrep-3.11/bin/grep -E
checking whether clang is Clang... yes
checking whether Clang needs flag to prevent "argument unused" warning when linking with -pthread... no
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for library containing dlopen... none required
checking for library containing kstat_lookup... no
checking for library containing gethostbyname... none required
checking for library containing perfstat_cpu... no
checking for library containing clock_gettime... none required
checking for library containing sendfile... none required
checking for library containing socket... none required
checking for clang option to enable large file support... none needed
checking for sys/ahafs_evProds.h... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libuv.pc
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10 SHELL=/nix/store/z1bida8wdb3xpx37abarh5g3d359yf21-bash-5.2p37/bin/bash
  CC       src/libuv_la-inet.lo
  CC       src/libuv_la-fs-poll.lo
  CC       src/libuv_la-idna.lo
  CC       src/libuv_la-random.lo
  CC       src/libuv_la-strscpy.lo
  CC       src/libuv_la-uv-data-getter-setters.lo
  CC       src/libuv_la-timer.lo
  CC       src/libuv_la-thread-common.lo
  CC       src/libuv_la-threadpool.lo
  CC       src/libuv_la-uv-common.lo
  CC       src/libuv_la-version.lo
  CC       src/libuv_la-strtok.lo
  CC       src/unix/libuv_la-async.lo
  CC       src/unix/libuv_la-core.lo
  CC       src/unix/libuv_la-dl.lo
  CC       src/unix/libuv_la-fs.lo
  CC       src/unix/libuv_la-getaddrinfo.lo
  CC       src/unix/libuv_la-getnameinfo.lo
  CC       src/unix/libuv_la-loop-watcher.lo
  CC       src/unix/libuv_la-loop.lo
  CC       src/unix/libuv_la-pipe.lo
  CC       src/unix/libuv_la-poll.lo
  CC       src/unix/libuv_la-process.lo
  CC       src/unix/libuv_la-random-devurandom.lo
  CC       src/unix/libuv_la-signal.lo
  CC       src/unix/libuv_la-stream.lo
  CC       src/unix/libuv_la-tcp.lo
  CC       src/unix/libuv_la-thread.lo
  CC       src/unix/libuv_la-tty.lo
  CC       src/unix/libuv_la-udp.lo
  CC       src/unix/libuv_la-bsd-ifaddrs.lo
  CC       src/unix/libuv_la-darwin-proctitle.lo
  CC       src/unix/libuv_la-darwin.lo
  CC       src/unix/libuv_la-fsevents.lo
  CC       src/unix/libuv_la-kqueue.lo
  CC       src/unix/libuv_la-proctitle.lo
  CC       src/unix/libuv_la-random-getentropy.lo
  CCLD     libuv.la
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j10 SHELL=/nix/store/z1bida8wdb3xpx37abarh5g3d359yf21-bash-5.2p37/bin/bash VERBOSE=y check
make  test/run-tests
make[1]: Entering directory '/private/tmp/nix-build-libuv-1.50.0.drv-0/source'
  CC       test/run_tests-echo-server.o
  CC       test/run_tests-blackhole-server.o
  CC       test/run_tests-test-active.o
  CC       test/run_tests-test-async.o
  CC       test/run_tests-runner.o
  CC       test/run_tests-test-async-null-cb.o
  CC       test/run_tests-test-close-fd.o
  CC       test/run_tests-test-callback-stack.o
  CC       test/run_tests-run-tests.o
  CC       test/run_tests-test-barrier.o
  CC       test/run_tests-test-condvar.o
  CC       test/run_tests-test-close-order.o
  CC       test/run_tests-test-connect-unspecified.o
  CC       test/run_tests-test-connection-fail.o
  CC       test/run_tests-test-cwd-and-chdir.o
  CC       test/run_tests-test-default-loop-close.o
  CC       test/run_tests-test-delayed-accept.o
  CC       test/run_tests-test-eintr-handling.o
  CC       test/run_tests-test-dlerror.o
  CC       test/run_tests-test-embed.o
  CC       test/run_tests-test-emfile.o
  CC       test/run_tests-test-env-vars.o
  CC       test/run_tests-test-error.o
  CC       test/run_tests-test-fail-always.o
  CC       test/run_tests-test-fs-copyfile.o
  CC       test/run_tests-test-fs-event.o
  CC       test/run_tests-test-fs-poll.o
  CC       test/run_tests-test-fs.o
  CC       test/run_tests-test-fs-readdir.o
  CC       test/run_tests-test-fs-fd-hash.o
  CC       test/run_tests-test-fs-open-flags.o
  CC       test/run_tests-test-fork.o
  CC       test/run_tests-test-getters-setters.o
  CC       test/run_tests-test-get-currentexe.o
  CC       test/run_tests-test-get-loadavg.o
  CC       test/run_tests-test-get-memory.o
  CC       test/run_tests-test-get-passwd.o
  CC       test/run_tests-test-getaddrinfo.o
  CC       test/run_tests-test-gethostname.o
  CC       test/run_tests-test-getnameinfo.o
  CC       test/run_tests-test-getsockname.o
  CC       test/run_tests-test-gettimeofday.o
  CC       test/run_tests-test-handle-fileno.o
  CC       test/run_tests-test-homedir.o
  CC       test/run_tests-test-hrtime.o
  CC       test/run_tests-test-idle.o
  CC       test/run_tests-test-idna.o
  CC       test/run_tests-test-iouring-pollhup.o
  CC       test/run_tests-test-ip4-addr.o
  CC       test/run_tests-test-ip6-addr.o
  CC       test/run_tests-test-ip-name.o
  CC       test/run_tests-test-ipc-heavy-traffic-deadlock-bug.o
  CC       test/run_tests-test-ipc-send-recv.o
  CC       test/run_tests-test-ipc.o
  CC       test/run_tests-test-loop-handles.o
  CC       test/run_tests-test-loop-alive.o
  CC       test/run_tests-test-loop-close.o
  CC       test/run_tests-test-loop-stop.o
  CC       test/run_tests-test-loop-time.o
  CC       test/run_tests-test-loop-configure.o
  CC       test/run_tests-test-metrics.o
  CC       test/run_tests-test-multiple-listen.o
  CC       test/run_tests-test-mutexes.o
  CC       test/run_tests-test-not-readable-nor-writable-on-read-error.o
  CC       test/run_tests-test-not-writable-after-shutdown.o
  CC       test/run_tests-test-osx-select.o
  CC       test/run_tests-test-pass-always.o
  CC       test/run_tests-test-ping-pong.o
  CC       test/run_tests-test-pipe-bind-error.o
  CC       test/run_tests-test-pipe-connect-error.o
  CC       test/run_tests-test-pipe-connect-multiple.o
  CC       test/run_tests-test-pipe-connect-prepare.o
  CC       test/run_tests-test-pipe-getsockname.o
  CC       test/run_tests-test-pipe-pending-instances.o
  CC       test/run_tests-test-pipe-sendmsg.o
  CC       test/run_tests-test-pipe-server-close.o
  CC       test/run_tests-test-pipe-close-stdout-read-stdin.o
  CC       test/run_tests-test-pipe-set-non-blocking.o
  CC       test/run_tests-test-pipe-set-fchmod.o
  CC       test/run_tests-test-platform-output.o
  CC       test/run_tests-test-poll.o
  CC       test/run_tests-test-poll-close.o
  CC       test/run_tests-test-poll-close-doesnt-corrupt-stack.o
  CC       test/run_tests-test-poll-closesocket.o
  CC       test/run_tests-test-poll-multiple-handles.o
  CC       test/run_tests-test-poll-oob.o
  CC       test/run_tests-test-process-priority.o
  CC       test/run_tests-test-process-title.o
  CC       test/run_tests-test-process-title-threadsafe.o
  CC       test/run_tests-test-queue-foreach-delete.o
  CC       test/run_tests-test-random.o
  CC       test/run_tests-test-readable-on-eof.o
  CC       test/run_tests-test-ref.o
  CC       test/run_tests-test-run-nowait.o
  CC       test/run_tests-test-run-once.o
  CC       test/run_tests-test-semaphore.o
  CC       test/run_tests-test-shutdown-close.o
  CC       test/run_tests-test-shutdown-eof.o
  CC       test/run_tests-test-shutdown-simultaneous.o
  CC       test/run_tests-test-shutdown-twice.o
  CC       test/run_tests-test-signal-multiple-loops.o
  CC       test/run_tests-test-signal-pending-on-close.o
  CC       test/run_tests-test-signal.o
  CC       test/run_tests-test-socket-buffer-size.o
  CC       test/run_tests-test-spawn.o
  CC       test/run_tests-test-stdio-over-pipes.o
  CC       test/run_tests-test-strscpy.o
  CC       test/run_tests-test-strtok.o
  CC       test/run_tests-test-tcp-alloc-cb-fail.o
  CC       test/run_tests-test-tcp-bind-error.o
  CC       test/run_tests-test-tcp-bind6-error.o
  CC       test/run_tests-test-tcp-close-accept.o
  CC       test/run_tests-test-tcp-close-while-connecting.o
  CC       test/run_tests-test-tcp-close-after-read-timeout.o
  CC       test/run_tests-test-tcp-close.o
  CC       test/run_tests-test-tcp-close-reset.o
  CC       test/run_tests-test-tcp-create-socket-early.o
  CC       test/run_tests-test-tcp-connect-error-after-write.o
  CC       test/run_tests-test-tcp-connect-error.o
  CC       test/run_tests-test-tcp-connect-timeout.o
  CC       test/run_tests-test-tcp-connect6-error.o
  CC       test/run_tests-test-tcp-flags.o
  CC       test/run_tests-test-tcp-open.o
  CC       test/run_tests-test-tcp-read-stop.o
  CC       test/run_tests-test-tcp-reuseport.o
  CC       test/run_tests-test-tcp-read-stop-start.o
  CC       test/run_tests-test-tcp-rst.o
  CC       test/run_tests-test-tcp-shutdown-after-write.o
  CC       test/run_tests-test-tcp-oob.o
  CC       test/run_tests-test-tcp-unexpected-read.o
  CC       test/run_tests-test-tcp-write-to-half-open-connection.o
  CC       test/run_tests-test-tcp-write-after-connect.o
  CC       test/run_tests-test-tcp-writealot.o
  CC       test/run_tests-test-tcp-write-fail.o
  CC       test/run_tests-test-tcp-try-write-error.o
  CC       test/run_tests-test-tcp-try-write.o
  CC       test/run_tests-test-tcp-write-in-a-row.o
  CC       test/run_tests-test-tcp-write-queue-order.o
  CC       test/run_tests-test-test-macros.o
  CC       test/run_tests-test-thread-equal.o
  CC       test/run_tests-test-thread-affinity.o
  CC       test/run_tests-test-thread.o
  CC       test/run_tests-test-thread-name.o
  CC       test/run_tests-test-thread-priority.o
  CC       test/run_tests-test-threadpool-cancel.o
  CC       test/run_tests-test-threadpool.o
  CC       test/run_tests-test-timer-again.o
  CC       test/run_tests-test-timer-from-check.o
  CC       test/run_tests-test-timer.o
  CC       test/run_tests-test-tty-duplicate-key.o
  CC       test/run_tests-test-tmpdir.o
  CC       test/run_tests-test-tty-escape-sequence-processing.o
  CC       test/run_tests-test-tty.o
  CC       test/run_tests-test-udp-alloc-cb-fail.o
  CC       test/run_tests-test-udp-bind.o
  CC       test/run_tests-test-udp-connect.o
  CC       test/run_tests-test-udp-connect6.o
  CC       test/run_tests-test-udp-create-socket-early.o
  CC       test/run_tests-test-udp-dgram-too-big.o
  CC       test/run_tests-test-udp-ipv6.o
  CC       test/run_tests-test-udp-mmsg.o
  CC       test/run_tests-test-udp-multicast-interface.o
  CC       test/run_tests-test-udp-multicast-interface6.o
  CC       test/run_tests-test-udp-multicast-join.o
  CC       test/run_tests-test-udp-multicast-join6.o
  CC       test/run_tests-test-udp-multicast-ttl.o
  CC       test/run_tests-test-udp-open.o
  CC       test/run_tests-test-udp-options.o
  CC       test/run_tests-test-udp-send-and-recv.o
  CC       test/run_tests-test-udp-send-hang-loop.o
  CC       test/run_tests-test-udp-send-immediate.o
  CC       test/run_tests-test-udp-sendmmsg-error.o
  CC       test/run_tests-test-udp-send-unreachable.o
  CC       test/run_tests-test-udp-try-send.o
  CC       test/run_tests-test-udp-recv-in-a-row.o
  CC       test/run_tests-test-udp-reuseport.o
  CC       test/run_tests-test-uname.o
  CC       test/run_tests-test-walk-handles.o
  CC       test/run_tests-runner-unix.o
  CC       test/run_tests-test-watcher-cross-stop.o
  CCLD     test/run-tests
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.50.0.drv-0/source'
make  check-TESTS
make[1]: Entering directory '/private/tmp/nix-build-libuv-1.50.0.drv-0/source'
1..356
ok 1 - platform_output
# Output from process `platform_output`:
# uv_get_process_title: /private/tmp/nix-build-libuv-1.50.0.drv-0/source/test/.libs/run-tests
# uv_cwd: /private/tmp/nix-build-libuv-1.50.0.drv-0/source
# uv_resident_set_memory: 9912320
# uv_uptime: 656063.000000
# uv_getrusage:
#   user: 0 sec 5226 microsec
#   system: 0 sec 7106 microsec
#   page faults: 0
#   maximum resident set size: 9728
# uv_available_parallelism: 10
# uv_cpu_info:
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 15699150
#   times.user: 25178290
#   times.idle: 94833670
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 13690930
#   times.user: 23457510
#   times.idle: 98640680
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 11669670
#   times.user: 20666460
#   times.idle: 103585500
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 9991700
#   times.user: 18315080
#   times.idle: 107740040
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 4465540
#   times.user: 15187080
#   times.idle: 116590490
#   times.
# irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 3218040
#   times.user: 14613350
#   times.idle: 118522100
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 2058780
#   times.user: 9822630
#   times.idle: 124549450
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 3035320
#   times.user: 13038620
#   times.idle: 120300500
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 2136990
#   times.user: 11527760
#   times.idle: 122793140
#   times.irq: 0
#   times.nice: 0
#   model: Apple M2 Pro
#   speed: 2400
#   times.sys: 1335920
#   times.user: 7406770
#   times.idle: 127770610
#   times.irq: 0
#   times.nice: 0
# uv_interface_addresses:
#   name: lo0
#   internal: 1
#   physical address: 00:00:00:00:00:00
#   address: 127.0.0.1
#   netmask: 255.0.0.0
#   name: lo0
#   internal: 1
#   physical address: 00:00:00:00:00:00
#   address: ::1
#   netmask: ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff
#   name: lo0
#   internal: 1
#   physical address: 00:00:00:00:00:00
#   ad
# dress: fe80::1
#   netmask: ffff:ffff:ffff:ffff::
#   name: lo0
#   internal: 1
#   physical address: 00:00:00:00:00:00
#   address: 127.0.0.2
#   netmask: none
#   name: en0
#   internal: 0
#   physical address: 4a:ef:b8:57:32:d3
#   address: fe80::1cba:2b4e:ecd2:a2e9
#   netmask: ffff:ffff:ffff:ffff::
#   name: en0
#   internal: 0
#   physical address: 4a:ef:b8:57:32:d3
#   address: 192.168.99.156
#   netmask: 255.255.255.0
#   name: awdl0
#   internal: 0
#   physical address: fa:82:5c:db:2a:80
#   address: fe80::f882:5cff:fedb:2a80
#   netmask: ffff:ffff:ffff:ffff::
#   name: llw0
#   internal: 0
#   physical address: fa:82:5c:db:2a:80
#   address: fe80::f882:5cff:fedb:2a80
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun1
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::fff3:93d0:e8b8:b3dc
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun2
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::2c9c:c4c7:acd9:f46b
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun3
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::
# b31f:d71c:1b72:cd30
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun4
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::ce81:b1c:bd2c:69e
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun5
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::4ff6:ec8e:b6d6:4be3
#   netmask: ffff:ffff:ffff:ffff::
#   name: utun6
#   internal: 0
#   physical address: 00:00:00:00:00:00
#   address: fe80::6055:42e8:30c:8251
#   netmask: ffff:ffff:ffff:ffff::
# uv_os_get_passwd:
#   euid: 363
#   gid: 350 (nixbld)
#     members: [ _nixbld1 _nixbld10 _nixbld11 _nixbld12 _nixbld13 _nixbld14 _nixbld15 _nixbld16 _nixbld17 _nixbld18 _nixbld19 _nixbld2 _nixbld20 _nixbld21 _nixbld22 _nixbld23 _nixbld24 _nixbld25 _nixbld26 _nixbld27 _nixbld28 _nixbld29 _nixbld3 _nixbld30 _nixbld31 _nixbld32 _nixbld4 _nixbld5 _nixbld6 _nixbld7 _nixbld8 _nixbld9 ]
#   username: _nixbld13
#   shell: /sbin/nologin
#   home directory: /var/empty
# uv_os_getpid: 81212
# uv_os_getppid: 80937
# uv_os_uname:
#   sysname: Darwin
#   release: 24.4.0
#   version: Darwin Kernel
#  Version 24.4.0: Fri Apr 11 18:33:39 PDT 2025; root:xnu-11417.101.15~117/RELEASE_ARM64_T6020
#   machine: arm64
# uv_getrusage_thread:
#   user: 0 sec 5775 microsec
#   system: 0 sec 8941 microsec
#   page faults: 0
#   maximum resident set size: 0
ok 2 - active
ok 3 - async
ok 4 - async_null_cb
ok 5 - async_ref
ok 6 - barrier_1
ok 7 - barrier_2
ok 8 - barrier_3
ok 9 - barrier_serial_thread
ok 10 - barrier_serial_thread_single
ok 11 - check_ref
ok 12 - clock_gettime
ok 13 - close_fd
ok 14 - close_order
ok 15 - closed_fd_events
ok 16 - condvar_1
ok 17 - condvar_2
ok 18 - condvar_3
ok 19 - condvar_4
ok 20 - connect_unspecified
ok 21 - connection_fail
ok 22 - connection_fail_doesnt_auto_close
ok 23 - cwd_and_chdir
ok 24 - default_loop_close
ok 25 - dlerror
ok 26 - eintr_handling
ok 27 - embed
ok 28 - env_vars
ok 29 - error_message
ok 30 - fork_close_signal_in_child
ok 31 - fork_signal_to_child
ok 32 - fork_signal_to_child_closed
ok 33 - fork_socketpair
ok 34 - fork_socketpair_started
ok 35 - fork_threadpool_queue_work_simple
ok 36 - fork_timer
ok 37 - fs_access
ok 38 - fs_async_dir
ok 39 - fs_async_sendfile
ok 40 - fs_async_sendfile_nodata
ok 41 - fs_chmod
ok 42 - fs_copyfile
ok 43 - fs_event_close_with_pending_delete_event
ok 44 - fs_event_close_with_pending_event
ok 45 - fs_event_getpath
ok 46 - fs_event_immediate_close
ok 47 - fs_event_no_callback_after_close
ok 48 - fs_event_no_callback_on_close
ok 49 - fs_event_ref
ok 50 - fs_event_start_and_close
ok 51 - fs_event_stop_in_cb
ok 52 - fs_event_watch_invalid_path
ok 53 - fs_file_async
ok 54 - fs_file_loop
ok 55 - fs_file_nametoolong
ok 56 - fs_file_noent
ok 57 - fs_file_open_append
ok 58 - fs_file_pos_after_op_with_offset
ok 59 - fs_file_sync
ok 60 - fs_file_write_null_buffer
ok 61 - fs_futime
ok 62 - fs_get_system_error
ok 63 - fs_link
ok 64 - fs_lutime
ok 65 - fs_mkdtemp
ok 66 - fs_mkstemp
ok 67 - fs_null_req
ok 68 - fs_open_dir
ok 69 - fs_partial_read
ok 70 - fs_partial_write
ok 71 - fs_poll
ok 72 - fs_poll_close_request
ok 73 - fs_poll_close_request_multi_start_stop
ok 74 - fs_poll_close_request_multi_stop_start
ok 75 - fs_poll_close_request_stop_when_active
ok 76 - fs_poll_getpath
ok 77 - fs_poll_ref
ok 78 - fs_posix_delete
ok 79 - fs_read_bufs
ok 80 - fs_read_dir
ok 81 - fs_read_file_eof
ok 82 - fs_read_write_null_arguments
ok 83 - fs_readdir_empty_dir
ok 84 - fs_readdir_file
ok 85 - fs_readdir_non_empty_dir
ok 86 - fs_readdir_non_existing_dir
ok 87 - fs_readlink
ok 88 - fs_realpath
ok 89 - fs_rename_to_existing_file
ok 90 - fs_scandir_early_exit
ok 91 - fs_scandir_empty_dir
ok 92 - fs_scandir_file
ok 93 - fs_scandir_non_existent_dir
ok 94 - fs_stat_batch_multiple
ok 95 - fs_stat_missing_path
ok 96 - fs_statfs
ok 97 - fs_symlink
ok 98 - fs_symlink_dir
ok 99 - fs_unlink_readonly
ok 100 - fs_utime
ok 101 - fs_utime_round
ok 102 - fs_write_alotof_bufs
ok 103 - fs_write_alotof_bufs_with_offset
ok 104 - fs_write_multiple_bufs
ok 105 - get_currentexe
ok 106 - get_group
ok 107 - get_loadavg
ok 108 - get_memory
ok 109 - get_osfhandle_valid_handle
ok 110 - getaddrinfo_basic
ok 111 - getaddrinfo_basic_sync
ok 112 - getaddrinfo_concurrent
ok 113 - gethostname
ok 114 - getsockname_tcp
ok 115 - getsockname_udp
ok 116 - getters_setters
ok 117 - gettimeofday
ok 118 - handle_fileno
ok 119 - handle_type_name
ok 120 - has_ref
ok 121 - homedir
ok 122 - idle_check
ok 123 - idle_ref
ok 124 - idle_starvation
ok 125 - idna_toascii
ok 126 - iouring_pollhup
ok 127 - ip4_addr
ok 128 - ip6_addr_link_local
ok 129 - ip6_pton
ok 130 - ip6_sin6_len
ok 131 - ip_name
ok 132 - ipc_heavy_traffic_deadlock_bug
ok 133 - ipc_send_recv_pipe
ok 134 - ipc_send_recv_pipe_inprocess
ok 135 - ipc_send_recv_tcp
ok 136 - ipc_send_recv_tcp_inprocess
ok 137 - ipc_send_zero
ok 138 - kill
ok 139 - kill_invalid_signum
ok 140 - loop_alive
ok 141 - loop_backend_timeout
ok 142 - loop_close
ok 143 - loop_configure
ok 144 - loop_handles
ok 145 - loop_instant_close
ok 146 - loop_stop
ok 147 - loop_stop_before_run
ok 148 - loop_update_time
ok 149 - metrics_idle_time
ok 150 - metrics_idle_time_thread
ok 151 - metrics_idle_time_zero
ok 152 - metrics_info_check
ok 153 - not_readable_nor_writable_on_read_error
ok 154 - not_writable_after_shutdown
ok 155 - open_osfhandle_valid_handle
ok 156 - osx_select # SKIP Cannot open /dev/tty as read-only: Device not configured
ok 157 - osx_select_many_fds # SKIP Cannot open /dev/tty as read-only: Device not configured
ok 158 - pipe_bind_error_addrinuse
ok 159 - pipe_bind_error_addrnotavail
ok 160 - pipe_bind_error_inval
ok 161 - pipe_bind_or_listen_error_after_close
ok 162 - pipe_close_stdout_read_stdin
ok 163 - pipe_connect_bad_name
ok 164 - pipe_connect_close_multiple
ok 165 - pipe_connect_multiple
ok 166 - pipe_connect_on_prepare
ok 167 - pipe_connect_to_file
ok 168 - pipe_getsockname
ok 169 - pipe_getsockname_abstract
ok 170 - pipe_getsockname_autobind
ok 171 - pipe_getsockname_blocking
ok 172 - pipe_listen_without_bind
ok 173 - pipe_overlong_path
ok 174 - pipe_pending_instances
ok 175 - pipe_ping_pong
ok 176 - pipe_ping_pong_vec
ok 177 - pipe_ref
ok 178 - pipe_ref2
ok 179 - pipe_ref3
ok 180 - pipe_ref4
ok 181 - pipe_sendmsg
ok 182 - pipe_server_close
ok 183 - pipe_set_chmod
ok 184 - pipe_set_non_blocking
ok 185 - poll_bad_fdtype
ok 186 - poll_close
ok 187 - poll_close_doesnt_corrupt_stack # SKIP Test only relevant on Windows
ok 188 - poll_closesocket # SKIP Test only relevant on Windows
ok 189 - poll_multiple_handles
ok 190 - poll_nested_kqueue
ok 191 - poll_oob
ok 192 - prepare_ref
ok 193 - process_ref
ok 194 - queue_foreach_delete
ok 195 - random_async
ok 196 - random_sync
ok 197 - readable_on_eof
ok 198 - ref
ok 199 - req_type_name
ok 200 - run_nowait
ok 201 - run_once
ok 202 - semaphore_1
ok 203 - semaphore_2
ok 204 - semaphore_3
ok 205 - shutdown_close_pipe
ok 206 - shutdown_simultaneous
ok 207 - signal_close_loop_alive
ok 208 - signal_multiple_loops
ok 209 - signal_pending_on_close
ok 210 - socket_buffer_size
ok 211 - spawn_and_kill
ok 212 - spawn_and_kill_with_std
ok 213 - spawn_and_ping
ok 214 - spawn_auto_unref
ok 215 - spawn_closed_process_io
ok 216 - spawn_detached
ok 217 - spawn_empty_env # SKIP doesn't work with DYLD_LIBRARY_PATH/LD_LIBRARY_PATH/LIBPATH
not ok 218 - spawn_exercise_sigchld_issue
# timeout
# Output from process `spawn_exercise_sigchld_issue`: (no output)
ok 219 - spawn_exit_code
ok 220 - spawn_fails
ok 221 - spawn_fails_check_for_waitpid_cleanup
ok 222 - spawn_fs_open
ok 223 - spawn_ignored_stdio
ok 224 - spawn_inherit_streams
ok 225 - spawn_preserve_env
ok 226 - spawn_quoted_path # SKIP Test for Windows
ok 227 - spawn_reads_child_path
ok 228 - spawn_relative_path
ok 229 - spawn_same_stdout_stderr
ok 230 - spawn_setuid_setgid # SKIP It should be run as root user
ok 231 - spawn_stdin
ok 232 - spawn_stdio_greater_than_3
ok 233 - spawn_stdout
ok 234 - spawn_stdout_and_stderr_to_file
ok 235 - spawn_stdout_and_stderr_to_file2
ok 236 - spawn_stdout_and_stderr_to_file_swap
ok 237 - spawn_stdout_to_file
ok 238 - spawn_tcp_server
ok 239 - stdio_emulate_iocp
ok 240 - stdio_over_pipes
ok 241 - strscpy
ok 242 - strtok
ok 243 - sys_error
ok 244 - tcp6_local_connect_timeout
ok 245 - tcp6_ping_pong
ok 246 - tcp6_ping_pong_vec
ok 247 - tcp_bind6_error_addrnotavail
ok 248 - tcp_bind6_error_fault
ok 249 - tcp_bind6_localhost_ok
ok 250 - tcp_bind_error_addrnotavail_1
ok 251 - tcp_bind_error_addrnotavail_2
ok 252 - tcp_bind_error_fault
ok 253 - tcp_bind_invalid_flags
ok 254 - tcp_bind_localhost_ok
ok 255 - tcp_bind_or_listen_error_after_close
ok 256 - tcp_bind_writable_flags
ok 257 - tcp_connect6_error_fault
ok 258 - tcp_connect_error_after_write
ok 259 - tcp_connect_error_fault
ok 260 - tcp_flags
ok 261 - tcp_listen_without_bind
ok 262 - tcp_local_connect_timeout
ok 263 - tcp_ref
ok 264 - tcp_ref2
ok 265 - tcp_ref2b
ok 266 - tcp_reuseport
ok 267 - tcp_rst
ok 268 - tcp_write_after_connect
ok 269 - tcp_write_fail
ok 270 - tcp_write_in_a_row
ok 271 - tcp_write_ready
ok 272 - test_macros
ok 273 - thread_create
ok 274 - thread_detach
ok 275 - thread_equal
ok 276 - thread_local_storage
ok 277 - thread_mutex
ok 278 - thread_mutex_recursive
ok 279 - thread_name
ok 280 - thread_name_threadpool
ok 281 - thread_rwlock
ok 282 - thread_rwlock_trylock
ok 283 - thread_stack_size
ok 284 - thread_stack_size_explicit
ok 285 - threadpool_cancel_fs
ok 286 - threadpool_cancel_getaddrinfo
ok 287 - threadpool_cancel_getnameinfo
ok 288 - threadpool_cancel_random
ok 289 - threadpool_cancel_single
ok 290 - threadpool_cancel_when_busy
ok 291 - threadpool_cancel_work
ok 292 - threadpool_queue_work_einval
ok 293 - threadpool_queue_work_simple
ok 294 - timer
ok 295 - timer_again
ok 296 - timer_early_check
ok 297 - timer_from_check
ok 298 - timer_huge_repeat
ok 299 - timer_huge_timeout
ok 300 - timer_init
ok 301 - timer_is_closing
ok 302 - timer_no_double_call_nowait
ok 303 - timer_no_double_call_once
ok 304 - timer_no_run_on_unref
ok 305 - timer_null_callback
ok 306 - timer_order
ok 307 - timer_ref
ok 308 - timer_ref2
ok 309 - timer_run_once
ok 310 - timer_start_twice
ok 311 - timer_zero_timeout
ok 312 - tmpdir
ok 313 - tty # SKIP Cannot open /dev/tty as read-only: Device not configured
ok 314 - tty_file
ok 315 - udp_alloc_cb_fail
ok 316 - udp_bind
ok 317 - udp_bind_reuseaddr
ok 318 - udp_connect
ok 319 - udp_connect6
ok 320 - udp_create_early
ok 321 - udp_create_early_bad_domain
ok 322 - udp_dgram_too_big
ok 323 - udp_dual_stack
ok 324 - udp_ipv6_only
ok 325 - udp_mmsg
ok 326 - udp_multicast_interface
ok 327 - udp_multicast_interface6
ok 328 - udp_multicast_ttl
ok 329 - udp_no_autobind
ok 330 - udp_open
ok 331 - udp_open_bound
ok 332 - udp_open_connect
ok 333 - udp_open_twice
ok 334 - udp_options
ok 335 - udp_options6
ok 336 - udp_ref
ok 337 - udp_ref2
ok 338 - udp_ref3
ok 339 - udp_reuseport
ok 340 - udp_send_and_recv
ok 341 - udp_send_immediate
ok 342 - udp_send_unix
ok 343 - udp_send_unreachable
ok 344 - udp_sendmmsg_error
ok 345 - udp_try_send
ok 346 - uname
ok 347 - unref_in_prepare_cb
ok 348 - utf8_decode1
ok 349 - utf8_decode1_overrun
ok 350 - walk_handles
ok 351 - watcher_cross_stop
ok 352 - we_get_signal
ok 353 - we_get_signal_one_shot
ok 354 - we_get_signals
ok 355 - we_get_signals_mixed
ok 356 - wtf8
[0;31mFAIL[m: test/run-tests
[0;31m======================================================[m
[0;31m1 of 1 test failed[m
[0;31mPlease report to https://github.com/libuv/libuv/issues[m
[0;31m======================================================[m
make[1]: *** [Makefile:5728: check-TESTS] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.50.0.drv-0/source'
make: *** [Makefile:5993: check-am] Error 2
```
