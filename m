From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Sun, 13 Oct 2024 12:51:21 +0000
Message-ID: <348253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/inkscape/inkscape/-/releases/INKSCAPE_1_4

Also update lib2geom, since Inkscape requires the newer version. For this, I cherry-picked the commit from https://github.com/NixOS/nixpkgs/pull/326652.
Closes #326652.
Cc @jtojnar

Marked as a draft, because the new version of lib2geom does not currently compile on macOS
```
lib2geom> [70/105] Building CXX object tests/CMakeFiles/planar-graph-test.dir/planar-graph-test.cpp.o
lib2geom> FAILED: tests/CMakeFiles/planar-graph-test.dir/planar-graph-test.cpp.o 
lib2geom> /nix/store/z60ayg9svn7msknnlazp2v6qgr3z8vvb-clang-wrapper-13.0.1/bin/clang++ -DGTEST_LINKED_AS_SHARED_LIBRARY=1 -I/tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom -I/nix/store/yhpphcgxcxccivxrjlq901vvah09ijmw-glib-2.80.4-dev/include/glib-2.0 -I/nix/store/mmfyl2jlbaxh7j7h2i568f5kz4j2k6ik-glib-2.80.4/lib/glib-2.0/include -I/tmp/nix-build-lib2geom-1.4.drv-0/source/include -I/tmp/nix-build-lib2geom-1.4.drv-0/source/include/2geom -O3 -DNDEBUG -std=c++20 -MD -MT tests/CMakeFiles/planar-graph-test.dir/planar-graph-test.cpp.o -MF tests/CMakeFiles/planar-graph-test.dir/planar-graph-test.cpp.o.d -o tests/CMakeFiles/planar-graph-test.dir/planar-graph-test.cpp.o -c /tmp/nix-build-lib2geom-1.4.drv-0/source/tests/planar-graph-test.cpp
lib2geom> In file included from /tmp/nix-build-lib2geom-1.4.drv-0/source/tests/planar-graph-test.cpp:42:
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:163:19: error: missing 'typename' prior to dependent type name 'std::list<Incidence>::iterator'
lib2geom>     using IncIt = std::list<Incidence>::iterator;
lib2geom>                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom>                   typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:164:24: error: missing 'typename' prior to dependent type name 'std::list<Incidence>::const_iterator'
lib2geom>     using IncConstIt = std::list<Incidence>::const_iterator;
lib2geom>                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom>                        typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:216:71: error: missing 'typename' prior to dependent type name 'Incidence::Sign'
lib2geom>         Incidence &_addIncidence(unsigned edge_index, double azimuth, Incidence::Sign sign)
lib2geom>                                                                       ^~~~~~~~~~~~~~~
lib2geom>                                                                       typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:235:28: error: missing 'typename' prior to dependent type name 'std::list<Vertex>::iterator'
lib2geom>     using VertexIterator = std::list<Vertex>::iterator;
lib2geom>                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom>                            typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:260:26: error: missing 'typename' prior to dependent type name 'std::vector<Edge>::iterator'
lib2geom>     using EdgeIterator = std::vector<Edge>::iterator;
lib2geom>                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom>                          typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:261:31: error: missing 'typename' prior to dependent type name 'std::vector<Edge>::const_iterator'
lib2geom>     using EdgeConstIterator = std::vector<Edge>::const_iterator;
lib2geom>                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom>                               typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:321:39: error: missing 'typename' prior to dependent type name 'Incidence::Sign'
lib2geom>     getIncidence(unsigned edge_index, Incidence::Sign sign) const
lib2geom>                                       ^~~~~~~~~~~~~~~
lib2geom>                                       typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:407:58: error: missing 'typename' prior to dependent type name 'Incidence::Sign'
lib2geom>     inline Path _getPathImpl(Incidence const *incidence, Incidence::Sign origin) const
lib2geom>                                                          ^~~~~~~~~~~~~~~
lib2geom>                                                          typename 
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/src/2geom/planar-graph.h:1100:1: error: missing 'typename' prior to dependent type name 'PlanarGraph<EL>::Incidence'
lib2geom> PlanarGraph<EL>::Incidence*
lib2geom> ^~~~~~~~~~~~~~~~~~~~~~~~~~
lib2geom> typename 
lib2geom> 9 errors generated.
lib2geom> [71/105] Linking CXX executable tests/affine-test
lib2geom> [72/105] Linking CXX executable tests/angle-test
lib2geom> [73/105] Building CXX object tests/CMakeFiles/polynomial-test.dir/polynomial-test.cpp.o
lib2geom> [74/105] Linking CXX executable tests/choose-test
lib2geom> [75/105] Linking CXX executable tests/circle-test
lib2geom> [76/105] Linking CXX executable tests/convex-hull-test
lib2geom> [77/105] Building CXX object tests/CMakeFiles/line-test.dir/line-test.cpp.o
lib2geom> [78/105] Building CXX object tests/CMakeFiles/bezier-test.dir/bezier-test.cpp.o
lib2geom> [79/105] Building CXX object tests/CMakeFiles/root-find-test.dir/root-find-test.cpp.o
lib2geom> [80/105] Building CXX object tests/CMakeFiles/sbasis-text-test.dir/sbasis-text-test.cpp.o
lib2geom> [81/105] Building CXX object tests/CMakeFiles/self-intersections-test.dir/self-intersections-test.cpp.o
lib2geom> [82/105] Building CXX object tests/CMakeFiles/sbasis-test.dir/sbasis-test.cpp.o
lib2geom> [83/105] Building CXX object tests/CMakeFiles/rect-test.dir/rect-test.cpp.o
lib2geom> /tmp/nix-build-lib2geom-1.4.drv-0/source/tests/rect-test.cpp:97:1: warning: 'TypedTestCaseIsDeprecated' is deprecated: TYPED_TEST_CASE is deprecated, please use TYPED_TEST_SUITE [-Wdeprecated-declarations]
lib2geom> TYPED_TEST_CASE(GenericRectTest, CoordTypes);
lib2geom> ^
lib2geom> /nix/store/1vrg84lc6n84rk0qbqwh54iyr5y5wqiw-gtest-1.15.2-dev/include/gtest/gtest-typed-test.h:230:38: note: expanded from macro 'TYPED_TEST_CASE'
lib2geom>   static_assert(::testing::internal::TypedTestCaseIsDeprecated(), ""); \
lib2geom>                                      ^
lib2geom> /nix/store/1vrg84lc6n84rk0qbqwh54iyr5y5wqiw-gtest-1.15.2-dev/include/gtest/internal/gtest-internal.h:1254:1: note: 'TypedTestCaseIsDeprecated' has been explicitly marked deprecated here
lib2geom> GTEST_INTERNAL_DEPRECATED(
lib2geom> ^
lib2geom> /nix/store/1vrg84lc6n84rk0qbqwh54iyr5y5wqiw-gtest-1.15.2-dev/include/gtest/internal/gtest-port.h:2383:59: note: expanded from macro 'GTEST_INTERNAL_DEPRECATED'
lib2geom> #define GTEST_INTERNAL_DEPRECATED(message) __attribute__((deprecated(message)))
lib2geom>                                                           ^
lib2geom> 1 warning generated.
lib2geom> [84/105] Building CXX object tests/CMakeFiles/implicitization-test.dir/implicitization-test.cpp.o
lib2geom> [85/105] Building CXX object tests/CMakeFiles/path-test.dir/path-test.cpp.o
lib2geom> ninja: build stopped: subcommand failed.
```
I haven't spent much time trying to fix this.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348253
base-commit: a1761d91f3b082b1db5b57159f86485a2114fd87
