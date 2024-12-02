From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llvm/flang
Date: Mon, 02 Dec 2024 16:32:59 +0000
Message-ID: <361133.c2512066494@nixpkgs.nixlore.dev>
In-Reply-To: <361133@nixpkgs.nixlore.dev>
References: <361133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361133#issuecomment-2512066494
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I [tried](https://github.com/LuNeder/nixpkgs/commit/7101d223217f62669cfcb0f3d7a5e89b28bf009e) copying #163878's derivation to see if I could make an updated PR but it gets a bunch of cmake errors (about dependencies?) compiling llvm 16/17/18/19.
Unfortunately I never compiled LLVM in my life so I have no idea how to fix that

Big list of CMAKE The dependency target "Bye"  does not exist errors
```
-- Configuring done (4.8s)

CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang" does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2028 (add_lit_target)
  test/CMakeLists.txt:88 (add_lit_testsuite)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-cmakefiles" does not
  exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-nongtestunit" does not
  exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-unit" does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-lib" does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-lib-analysis" does not
  exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target
  "check-flang-lib-analysis-aliasanalysis" does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target
  "check-flang-lib-analysis-aliasanalysis-cmakefiles" does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-lib-analysis-cmakefiles"
  does not exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)


CMake Error at /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:1962 (add_dependencies):
  The dependency target "Bye" of target "check-flang-lib-cmakefiles" does not
  exist.
Call Stack (most recent call first):
  /nix/store/jvjdsdspxxs22hl47mlzp4kpgfc4a47n-llvm-18.1.8-dev/lib/cmake/llvm/AddLLVM.cmake:2063 (add_lit_target)
  test/CMakeLists.txt:97 (add_lit_testsuites)
```
If there are any good resources out there on how to compile LLVM and stuff I'd be more than happy to try to open a PR myself! :)
