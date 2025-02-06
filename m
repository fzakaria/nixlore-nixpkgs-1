From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antlr4.runtime.cpp: incorrect INTERFACE_INCLUDE_DIRECTORIES when importing with cmake
Date: Thu, 06 Feb 2025 04:36:36 +0000
Message-ID: <379757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379757
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In antlr-runtime-cpp-4.13.2, the provided cmake targets antlr4_shared and antlr4_static cannot be used because their INTERFACE_INCLUDE_DIRECTORIES references an incorrect path. 
```bash
>   Imported target "antlr4_shared" includes non-existent path
>
>     "/nix/store/caraxmsc2zrip97sjkr1zl650ykyk1z1-antlr-runtime-cpp-4.13.2/include/antlr4-runtime"
>
>   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
>
>   * The path was deleted, renamed, or moved to another location.
>
>   * An install or uninstall procedure did not complete successfully.
>
>   * The installation package was faulty and references files it does not
>   provide.
```
This incorrectly references the `out` output.

The path should actually be within the `dev` output:
```
/nix/store/gjcs0xqfjk16lx2z2g2a73zm0jrih2x5-antlr-runtime-cpp-4.13.2-dev/include/antlr4-runtime/atn/
```

The old ANTLR4_INCLUDE_DIR variable is correctly set in antlr4-runtime-config.cmake, it is just antlr4-targets.cmake which is wrong.
```console
$ grep -R include/antlr4-runtime .
./lib/cmake/antlr4-runtime/antlr4-runtime-config.cmake:set_and_check(ANTLR4_INCLUDE_DIR "/nix/store/gjcs0xqfjk16lx2z2g2a73zm0jrih2x5-antlr-runtime-cpp-4.13.2-dev/include/antlr4-runtime")
./lib/cmake/antlr4-runtime/antlr4-targets.cmake:  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include/antlr4-runtime"
./lib/cmake/antlr4-runtime/antlr4-targets.cmake:  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include/antlr4-runtime"
```

Possibly caused by https://github.com/antlr/antlr4/pull/4661

### Steps to reproduce

1. clone this repo: https://github.com/rina-forks/antlr4-nix-repro
2. run `./build.sh` and observe no cmake error, using the nixpkgs ref immediately before https://github.com/NixOS/nixpkgs/pull/354371
3. in build.sh, comment out the second assignment to `$ref`.
4. `rm -rf build`
5. run `./build.sh` and observe cmake error, using a more recent nixpkgs ref which includes https://github.com/NixOS/nixpkgs/pull/354371

### Expected behaviour

one should be able to build cpp projects depending on antlr4_shared/static

### Screenshots

_No response_

### Relevant log output

from the repro steps

```console
$ ./build.sh
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /usr/bin/cc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /usr/bin/c++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Java: /usr/lib64/jvm/java-17-openjdk-17/bin/java (found version "17.0.13") found components: Runtime
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found antlr4cpp libs: /nix/store/gjcs0xqfjk16lx2z2g2a73zm0jrih2x5-antlr-runtime-cpp-4.13.2-dev/lib and includes: /nix/store/gjcs0xqfjk16lx2z2g2a73zm0jrih2x5-antlr-runtime-cpp-4.13.2-dev/include/antlr4-runtime 
-- Antlr4 Grammar - Building Common Include-, Source- and Tokenfiles, Listener Include- and Sourcefiles, Visitor Include- and Sourcefiles in Namespace aslt
-- antlr generated include: /home/rina/progs/antlr4-nix-repro/build/antlr4_generated_src/Grammar
-- Configuring done (0.4s)
CMake Error in CMakeLists.txt:
  Imported target "antlr4_shared" includes non-existent path

    "/nix/store/caraxmsc2zrip97sjkr1zl650ykyk1z1-antlr-runtime-cpp-4.13.2/include/antlr4-runtime"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done (0.0s)
CMake Generate step failed.  Build files cannot be regenerated correctly.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1`
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rina/.config/nix/nix.conf:/home/rina/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/usr/local/etc/xdg/nix/nix.conf:/usr/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


### Notify maintainers

no maintainers :(

@hzeller fyi as author of 3.12 pr https://github.com/NixOS/nixpkgs/pull/354371, but please don't feel pressured to work on this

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379757
