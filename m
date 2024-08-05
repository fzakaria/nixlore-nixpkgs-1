From: "sgrb" <sgrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: osquery-5.12.2
Date: Mon, 05 Aug 2024 18:17:12 +0000
Message-ID: <332533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332533
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nix build nixpkgs/50d494e5a4370394af0e09db2a2e864f146ff3b6#legacyPackages.x86_64-linux.osquery`

### Build log

```
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
-- The C compiler identification is unknown
-- The CXX compiler identification is unknown
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Check for working C compiler: /nix/store/pglcybidbkf4pc3fkiqmjspsfr2xs7h5-osquery-toolchain-bin/usr/bin/clang
-- Check for working C compiler: /nix/store/pglcybidbkf4pc3fkiqmjspsfr2xs7h5-osquery-toolchain-bin/usr/bin/clang - broken
CMake Error at /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/share/cmake-3.29/Modules/CMakeTestCCompiler.cmake:67 (message):
  The C compiler

    "/nix/store/pglcybidbkf4pc3fkiqmjspsfr2xs7h5-osquery-toolchain-bin/usr/bin/clang"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/build/source/build/CMakeFiles/CMakeScratch/TryCompile-Z4uLEz'
    
    Run Build Command(s): /nix/store/4mwzwdhdiqviz9bsb4i8ngy5j04qkvf5-ninja-1.12.1/bin/ninja -v cmTC_8420a
    [1/2] /nix/store/pglcybidbkf4pc3fkiqmjspsfr2xs7h5-osquery-toolchain-bin/usr/bin/clang    -o CMakeFiles/cmTC_8420a.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-Z4uLEz/testCCompiler.c
    FAILED: CMakeFiles/cmTC_8420a.dir/testCCompiler.c.o 
    /nix/store/pglcybidbkf4pc3fkiqmjspsfr2xs7h5-osquery-toolchain-bin/usr/bin/clang    -o CMakeFiles/cmTC_8420a.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-Z4uLEz/testCCompiler.c
    Inconsistency detected by ld.so: dl-call-libc-early-init.c: 37: _dl_call_libc_early_init: Assertion `sym != NULL' failed!
    ninja: build stopped: subcommand failed.
```
Full log: https://gist.github.com/sgrb/671b2b571d6a38c2755372ce38116906

### Additional context

Add any other context about the problem here.

### Notify maintainers

@znewman01 @nlewo @squalus
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240708.655a58a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - channels(slava): `""`
 - nixpkgs: `/etc/nix/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332533
