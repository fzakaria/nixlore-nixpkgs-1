From: "lajp" <lajp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbt-with-scala-native: fails to run scala native example project
Date: Sat, 28 Jun 2025 13:52:56 +0000
Message-ID: <420767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420767
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trying to run the scala native sample project results in a compilation error.

### Steps to reproduce

```bash
nix shell nixpkgs/nixos-unstable#{sbt-with-scala-native,clang}
sbt new scala-native/scala-native.g8
cd scala-native-seed-project
sbt run
```

### Expected behaviour

I expect the sample project to compile and run without issues

### Screenshots

_No response_

### Relevant log output

```console
[info] welcome to sbt 1.10.6 (N/A Java 21.0.7)
[info] loading settings for project scala-native-seed-project-build from plugins.sbt...
[info] loading project definition from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/project
[info] loading settings for project scala-native-seed-project from build.sbt...
[info] set current project to scala-native-seed-project (in build file:/tmp/tmp.MmuAMCz3VS/scala-native-seed-project/)
[info] Linking (multithreadingEnabled=true, disable if not used) (763 ms)
[info] Discovered 869 classes and 5313 methods after classloading
[info] Checking intermediate code (quick) (28 ms)
[info] Multithreading was not explicitly enabled - initial class loading has not detected any usage of system threads. Multithreading support will be disabled to improve performance.
[info] Linking (multithreadingEnabled=false) (217 ms)
[info] Discovered 488 classes and 2474 methods after classloading
[info] Checking intermediate code (quick) (5 ms)
[info] Discovered 467 classes and 1895 methods after optimization
[info] Optimizing (debug mode) (332 ms)
[info] Produced 43 LLVM IR files
[info] Generating intermediate code (443 ms)
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:17:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:22:
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:30: error: unknown type name 'ldiv_t'
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error]       |                              ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:82: error: no member named 'ldiv' in the global namespace
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error]       |                                                                                ~~^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:30: error: unknown type name 'lldiv_t'
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error]       |                              ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:93: error: no member named 'lldiv' in the global namespace
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error]       |                                                                                           ~~^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Unwind-seh.cpp:16:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:22:
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:30: error: unknown type name 'ldiv_t'
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error]       |                              ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:82: error: no member named 'ldiv' in the global namespace
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/eh.cpp:1:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/exception:81:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/__exception/exception_ptr.h:15:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:175:3: error: reference to unresolved using declaration
[error]   175 |   _LIBUNWIND_ABORT("unsupported x86 register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:219:3: error: reference to unresolved using declaration
[error]   219 |   _LIBUNWIND_ABORT("unsupported x86 register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |                                                                                ~~^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:30: error: unknown type name 'lldiv_t'
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/__memory/construct_at.h:23:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/new:358:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:86:
[error]       |     ^
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:94:
[error] /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/stdlib.h:38:12: error: no member named 'abort' in namespace 'std'
[error]    38 | using std::abort;
[error]       |       ~~~~~^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:250:3: error: reference to unresolved using declaration
[error]   250 |   _LIBUNWIND_ABORT("no x86 float registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/stdlib.h:39:12: error: no member named 'atexit' in namespace 'std'
[error]       |                              ^
[error]    39 | using std::atexit;
[error]       |       ~~~~~^
[error] /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/stdlib.h:40:12: error: no member named 'exit' in namespace 'std'
[error]    40 | using std::exit;
[error]       |       ~~~~~^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/eh.cpp:1:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/exception:81:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/__exception/exception_ptr.h:15:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/__memory/construct_at.h:23:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/new:358:
[error] In file included from /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:86:
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:93: error: no member named 'lldiv' in the global namespace
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:30: error: unknown type name 'ldiv_t'
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error]       |                              ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:143:82: error: no member named 'ldiv' in the global namespace
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error]       |                                                                                           ~~^
[error] 4 errors generated.
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error]   143 | inline _LIBCPP_HIDE_FROM_ABI ldiv_t div(long __x, long __y) _NOEXCEPT { return ::ldiv(__x, __y); }
[error]       |                                                                                ~~^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:30: error: unknown type name 'lldiv_t'
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error]       |                              ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:254:3: error: reference to unresolved using declaration
[error]   254 |   _LIBUNWIND_ABORT("no x86 float registers");
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/stdlib.h:145:93: error: no member named 'lldiv' in the global namespace
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:258:3: error: reference to unresolved using declaration
[error]   258 |   _LIBUNWIND_ABORT("no x86 vector registers");
[error]   145 | inline _LIBCPP_HIDE_FROM_ABI lldiv_t div(long long __x, long long __y) _NOEXCEPT { return ::lldiv(__x, __y); }
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |                                                                                           ~~^
[error] 7 errors generated.
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:262:3: error: reference to unresolved using declaration
[error]   262 |   _LIBUNWIND_ABORT("no x86 vector registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:412:3: error: reference to unresolved using declaration
[error]   412 |   _LIBUNWIND_ABORT("unsupported x86_64 register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:473:3: error: reference to unresolved using declaration
[error]   473 |   _LIBUNWIND_ABORT("unsupported x86_64 register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:553:3: error: reference to unresolved using declaration
[error]   553 |   _LIBUNWIND_ABORT("no x86_64 float registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:557:3: error: reference to unresolved using declaration
[error]   557 |   _LIBUNWIND_ABORT("no x86_64 float registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:579:3: error: reference to unresolved using declaration
[error]   579 |   _LIBUNWIND_ABORT("no x86_64 vector registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:589:3: error: reference to unresolved using declaration
[error]   589 |   _LIBUNWIND_ABORT("no x86_64 vector registers");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:819:3: error: reference to unresolved using declaration
[error]   819 |   _LIBUNWIND_ABORT("unsupported ppc register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:982:3: error: reference to unresolved using declaration
[error]   982 |   _LIBUNWIND_ABORT("unsupported ppc register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/libunwind.cpp:33:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/AddressSpace.hpp:26:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/EHHeaderParser.hpp:20:
[error] In file included from /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/DwarfParser.hpp:25:
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/Registers.hpp:1386:3: error: reference to unresolved using declaration
[error]  1386 |   _LIBUNWIND_ABORT("unsupported ppc64 register");
[error]       |   ^
[error] /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/platform/posix/libunwind/config.h:160:5: note: expanded from macro '_LIBUNWIND_ABORT'
[error]   160 |     abort();                                                                   \
[error]       |     ^
[error] /nix/store/7kn7ywqsbgyldvbjwd06ks0dc999dmpf-libcxx-19.1.7-dev/include/c++/v1/cstdlib:123:1: note: using declaration annotated with 'using_if_exists' here
[error]   123 | using ::abort _LIBCPP_USING_IF_EXISTS;
[error]       | ^
[error] fatal error: too many errors emitted, stopping now [-ferror-limit=]
[error] 20 errors generated.
[info] Compiling to native code (1132 ms)
[info] Total (2869 ms)
[error] java.util.concurrent.RejectedExecutionException: Task scala.concurrent.impl.CallbackRunnable@5a240584 rejected from java.util.concurrent.ThreadPoolExecutor@14da168[Shutting down, pool size = 15, active threads = 15, queued tasks = 0, completed tasks = 6982]
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$AbortPolicy.rejectedExecution(ThreadPoolExecutor.java:2081)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.reject(ThreadPoolExecutor.java:841)
[error] java.util.concurrent.RejectedExecutionException: Task scala.concurrent.impl.CallbackRunnable@45ee8bbf rejected from java.util.concurrent.ThreadPoolExecutor@14da168[Shutting down, pool size = 15, active threads = 15, queued tasks = 0, completed tasks = 6982]
[error] java.util.concurrent.RejectedExecutionException: Task scala.concurrent.impl.CallbackRunnable@6ff5ca65 rejected from java.util.concurrent.ThreadPoolExecutor@14da168[Shutting down, pool size = 9, active threads = 9, queued tasks = 0, completed tasks = 6988]
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$AbortPolicy.rejectedExecution(ThreadPoolExecutor.java:2081)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.reject(ThreadPoolExecutor.java:841)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.execute(ThreadPoolExecutor.java:1376)
[error] 	at scala.concurrent.impl.ExecutionContextImpl.execute(ExecutionContextImpl.scala:24)
[error] 	at scala.concurrent.impl.CallbackRunnable.executeWithValue(Promise.scala:82)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.dispatchOrAddCallback(Promise.scala:326)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.onComplete(Promise.scala:317)
[error] 	at scala.concurrent.impl.Promise.transform(Promise.scala:41)
[error] 	at scala.concurrent.impl.Promise.transform$(Promise.scala:39)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.transform(Promise.scala:197)
[error] 	at scala.concurrent.Future.map(Future.scala:292)
[error] 	at scala.concurrent.Future.map$(Future.scala:292)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.map(Promise.scala:197)
[error] 	at scala.concurrent.Future.$anonfun$zipWith$1(Future.scala:457)
[error] 	at scala.concurrent.Future.$anonfun$flatMap$1(Future.scala:307)
[error] 	at scala.concurrent.impl.Promise.$anonfun$transformWith$1(Promise.scala:51)
[error] 	at scala.concurrent.impl.CallbackRunnable.run(Promise.scala:74)
[error] 	at scala.concurrent.BatchingExecutor$Batch.processBatch$1(BatchingExecutor.scala:67)
[error] 	at scala.concurrent.BatchingExecutor$Batch.$anonfun$run$1(BatchingExecutor.scala:82)
[error] 	at scala.runtime.java8.JFunction0$mcV$sp.apply(JFunction0$mcV$sp.java:23)
[error] 	at scala.concurrent.BlockContext$.withBlockContext(BlockContext.scala:85)
[error] 	at scala.concurrent.BatchingExecutor$Batch.run(BatchingExecutor.scala:59)
[error] 	at scala.concurrent.Future$InternalCallbackExecutor$.unbatchedExecute(Future.scala:875)
[error] 	at scala.concurrent.BatchingExecutor.execute(BatchingExecutor.scala:110)
[error] 	at scala.concurrent.BatchingExecutor.execute$(BatchingExecutor.scala:107)
[error] 	at scala.concurrent.Future$InternalCallbackExecutor$.execute(Future.scala:873)
[error] 	at scala.concurrent.impl.CallbackRunnable.executeWithValue(Promise.scala:82)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1$adapted(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.tryComplete(Promise.scala:298)
[error] 	at scala.concurrent.Promise.complete(Promise.scala:53)
[error] 	at scala.concurrent.Promise.complete$(Promise.scala:52)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.complete(Promise.scala:197)
[error] 	at scala.concurrent.impl.Promise.$anonfun$transform$1(Promise.scala:42)
[error] 	at scala.concurrent.impl.CallbackRunnable.run(Promise.scala:74)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
[error] 	at java.base/java.lang.Thread.run(Thread.java:1583)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$AbortPolicy.rejectedExecution(ThreadPoolExecutor.java:2081)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.reject(ThreadPoolExecutor.java:841)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.execute(ThreadPoolExecutor.java:1376)
[error] 	at scala.concurrent.impl.ExecutionContextImpl.execute(ExecutionContextImpl.scala:24)
[error] 	at scala.concurrent.impl.CallbackRunnable.executeWithValue(Promise.scala:82)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1$adapted(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.tryComplete(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise.completeWithFailure(Promise.scala:34)
[error] 	at scala.concurrent.impl.Promise.$anonfun$transform$1(Promise.scala:42)
[error] 	at scala.concurrent.impl.CallbackRunnable.run(Promise.scala:74)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
[error] 	at java.base/java.lang.Thread.run(Thread.java:1583)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.execute(ThreadPoolExecutor.java:1376)
[error] 	at scala.concurrent.impl.ExecutionContextImpl.execute(ExecutionContextImpl.scala:24)
[error] 	at scala.concurrent.impl.CallbackRunnable.executeWithValue(Promise.scala:82)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.$anonfun$tryComplete$1$adapted(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise$DefaultPromise.tryComplete(Promise.scala:298)
[error] 	at scala.concurrent.impl.Promise.completeWithFailure(Promise.scala:34)
[error] 	at scala.concurrent.impl.Promise.$anonfun$transform$1(Promise.scala:42)
[error] 	at scala.concurrent.impl.CallbackRunnable.run(Promise.scala:74)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
[error] 	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
[error] 	at java.base/java.lang.Thread.run(Thread.java:1583)
[error] Failed to compile /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/eh.cpp
[error] (Compile / nativeLink) Failed to compile /tmp/tmp.MmuAMCz3VS/scala-native-seed-project/target/scala-3.3.3/native/dependencies/nativelib_native0.5_3-0.5.1-0/scala-native/eh.cpp
[error] Total time: 3 s, completed Jun 28, 2025, 3:46:50 PM
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250622.c7ab752`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/m9ixqfn070r888862v5q94fhjrqppxrf-source`

### Notify maintainers

@NeQuissimus @kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420767
