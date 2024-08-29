From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.mingwW64.abseil-cpp` and `pkgsCross.mingw32.abseil-cpp`
Date: Thu, 29 Aug 2024 10:36:11 +0000
Message-ID: <338152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338152
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.mingwW64.abseil-cpp` or `pkgsCross.mingw32.abseil-cpp`

### Build log

Relevant parts:
```
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - not found
-- Check if compiler accepts -pthread
-- Check if compiler accepts -pthread - no
-- Found Threads: TRUE
```
```
[ 27%] Building CXX object absl/base/CMakeFiles/base.dir/internal/unscaledcycleclock.cc.obj
[ 27%] Linking CXX shared library ../../bin/libabsl_debugging_internal.dll
[ 27%] Built target int128
/build/source/absl/base/internal/thread_identity.cc:18:10: fatal error: pthread.h: No such file or directory
   18 | #include <pthread.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[2]: *** [absl/base/CMakeFiles/base.dir/build.make:122: absl/base/CMakeFiles/base.dir/internal/thread_identity.cc.obj] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 27%] Built target debugging_internal
[ 27%] Building CXX object absl/debugging/CMakeFiles/stacktrace.dir/stacktrace.cc.obj
```
Full gist:
https://gist.github.com/JonBoyleCoding/8543895df19d229a2cc34db07e6e70dc

### Additional context

Looks like it's unable to find the relevant pthreads library, or at least the headers. This is required for `protobuf` to build.

### Notify maintainers

@GaetanLepage

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-117-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/jonathan/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338152
