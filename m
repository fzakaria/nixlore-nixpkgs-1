From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.boost
Date: Tue, 18 Jun 2024 04:28:20 +0000
Message-ID: <320685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320685
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.boost`

### Build log
```
boost> 1 warning generated.
boost> clang-linux.compile.c++ bin.v2/libs/url/build/clang-linux-cross/release/threading-multi/visibility-hidden/src.o
boost> clang-linux.compile.c++ bin.v2/libs/test/build/clang-linux-cross/release/link-static/threading-multi/visibility-hidden/unit_test_parameters.o
boost> clang-linux.archive bin.v2/libs/test/build/clang-linux-cross/release/link-static/threading-multi/visibility-hidden/libboost_test_exec_monitor.a
boost> boost-install.generate-cmake-variant- bin.v2/libs/test/build/clang-linux-cross/release/threading-multi/visibility-hidden/libboost_test_exec_monitor-variant-shared.cmake
boost> common.copy /build/boost_1_81_0/stage/lib/cmake/boost_test_exec_monitor-1.81.0/libboost_test_exec_monitor-variant-shared.cmake
boost> common.copy /build/boost_1_81_0/stage/lib/libboost_test_exec_monitor.a
boost> clang-linux.link.dll bin.v2/libs/url/build/clang-linux-cross/release/threading-multi/visibility-hidden/libboost_url.so.1.81.0
boost> clang++: error: unable to execute command: Executable "ld" doesn't exist!
boost> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
boost>
boost>     "aarch64-unknown-linux-gnu-c++"  -o "bin.v2/libs/url/build/clang-linux-cross/release/threading-multi/visibility-hidden/libboost_url.so.1.81.0"  -Wl,-soname -Wl,libboost_url.so.1.81.0 -shared -Wl,--start-group "bin.v2/libs/url/build/clang-linux-cross/release/threading-multi/visibility-hidden/src.o"  -Wl,-Bstatic  -Wl,-Bdynamic -lrt -Wl,--end-group -fPIC -pthread -fvisibility=hidden -fvisibility-inlines-hidden --target=arm64-pc-linux
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@hjones2199

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.158, NixOS, 24.05 (Uakari), 24.05.20240506.6ff120a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320685
