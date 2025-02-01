From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.gperftools
Date: Sat, 01 Feb 2025 04:47:38 +0000
Message-ID: <378442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378442
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.gperftools`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
gperftools> libtool: link: aarch64-unknown-linux-gnu-ranlib .libs/libtcmalloc_internal_with_asserts.a
gperftools> libtool: link: rm -fr .libs/libtcmalloc_internal_with_asserts.lax
gperftools> libtool: link: ( cd ".libs" && rm -f "libtcmalloc_internal_with_asserts.la" && ln -s "../libtcmalloc_internal_with_asserts.la" "libtcmalloc_internal_with_asserts.la" )
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -g -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profiler3_unittest src/tests/profiler3_unittest-profiler_unittest.o src/tests/profiler3_unittest-testutil.o  ./.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -g -DNO_THREADS -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profiler1_unittest src/tests/profiler1_unittest-profiler_unittest.o src/tests/profiler1_unittest-testutil.o  ./.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profiledata_unittest src/tests/profiledata_unittest.o  ./.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profile_handler_unittest src/tests/profile_handler_unittest-profile-handler_unittest.o  ./.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -g -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profiler4_unittest src/tests/profiler4_unittest-profiler_unittest.o src/tests/profiler4_unittest-testutil.o  /build/source/.libs/libstacktrace.a /build/source/.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> libtool: link: aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -g -DNO_THREADS -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -g -O2 -o .libs/profiler2_unittest src/tests/profiler2_unittest-profiler_unittest.o src/tests/profiler2_unittest-testutil.o  /build/source/.libs/libstacktrace.a /build/source/.libs/libprofiler.so -lpthread -pthread -Wl,-rpath -Wl,/nix/store/0aan3ngbl22xd2wqvpplb04xwa9n0c5q-gperftools-aarch64-unknown-linux-gnu-2.15/lib
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO './.libs/libprofiler.so'
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> make: *** [Makefile:4282: profile_handler_unittest] Error 1
gperftools> make: *** Waiting for unfinished jobs....
gperftools> make: *** [Makefile:4296: profiler1_unittest] Error 1
gperftools> make: *** [Makefile:4312: profiler3_unittest] Error 1
gperftools> make: *** [Makefile:4288: profiledata_unittest] Error 1
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO '/build/source/.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO '/build/source/.libs/libprofiler.so'
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> make: *** [Makefile:4320: profiler4_unittest] Error 1
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas4_acq' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas4_2.S.o)' is referenced by DSO '/build/source/.libs/libprofiler.so'
gperftools> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_swp4_rel' in '/nix/store/jv0dg0vkq7dyqbkr6j4ns9b0jak83yyw-aarch64-unknown-linux-gnu-clang-wrapper-19.1.6/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_swp4_3.S.o)' is referenced by DSO '/build/source/.libs/libprofiler.so'
gperftools> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
gperftools> make: *** [Makefile:4304: profiler2_unittest] Error 1
gperftools> libtool: compile:  aarch64-unknown-linux-gnu-clang++ -std=gnu++11 -DHAVE_CONFIG_H -I. -I./src -I./src -pthread -DNDEBUG -Wall -Wwrite-strings -Woverloaded-virtual -Wno-sign-compare -Wno-unused-result -fsized-deallocation -faligned-new -fno-omit-frame-pointer -momit-leaf-frame-pointer -DENABLE_EMERGENCY_MALLOC -g -O2 -c src/heap-checker.cc -o src/libtcmalloc_la-heap-checker.o >/dev/null 2>&1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`

### Notify maintainers

@vcunat 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378442
