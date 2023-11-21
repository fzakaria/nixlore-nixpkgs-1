From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: 2.8.3 -> 2.18.0
Date: Tue, 21 Nov 2023 12:28:42 +0000
Message-ID: <268876.c1820833211@nixpkgs.nixlore.dev>
In-Reply-To: <268876@nixpkgs.nixlore.dev>
References: <268876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268876#issuecomment-1820833211
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on following:

```
Test project /home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb/test
Constructing a list of tests
Done constructing a list of tests
Updating test list for fixtures
Added 0 tests to meet fixture requirements
Checking test dependency graph...
Checking test dependency graph end
test 1
    Start 1: tiledb_unit

1: Test command: /home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb/test/tiledb_unit "--durations=yes"
1: Working Directory: /home/imincik/Projects/nix/nixpkgs/code/source/test
1: Test timeout computed to be: 10000000
test 2
    Start 2: test_ci_asserts

2: Test command: /home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb/test/ci/test_assert
2: Working Directory: /home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb/test/ci
2: Test timeout computed to be: 10000000
1: Errors occurred during startup!
1:   Found an unclosed tag while registering test case 'Dimension: Test
1:   map_to_uint64, float32' at /home/imincik/Projects/nix/nixpkgs/code/source/
1:   test/src/unit-dimension.cc:274
1/2 Test #1: tiledb_unit ......................***Failed    0.01 sec
Errors occurred during startup!
  Found an unclosed tag while registering test case 'Dimension: Test
  map_to_uint64, float32' at /home/imincik/Projects/nix/nixpkgs/code/source/
  test/src/unit-dimension.cc:274

2: Assert did not exit!
2: Randomness seeded to: 1241610924
2: retval is 0 (0x0) from /home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb/test/ci/try_assert
2: ===============================================================================
2: All tests passed (1 assertion in 1 test case)
2:
2/2 Test #2: test_ci_asserts ..................   Passed    0.01 sec

50% tests passed, 1 tests failed out of 2

Total Test time (real) =   0.01 sec

The following tests FAILED:
	  1 - tiledb_unit (Failed)
Errors while running CTest
make[7]: *** [test/CMakeFiles/check.dir/build.make:70: test/CMakeFiles/check] Error 8
make[7]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb'
make[6]: *** [CMakeFiles/Makefile2:13681: test/CMakeFiles/check.dir/all] Error 2
make[6]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb'
make[5]: *** [CMakeFiles/Makefile2:13688: test/CMakeFiles/check.dir/rule] Error 2
make[5]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb'
make[4]: *** [Makefile:4261: check] Error 2
make[4]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build/tiledb'

make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 2
make[3]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build'
make[2]: *** [CMakeFiles/Makefile2:220: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build'
make[1]: *** [CMakeFiles/Makefile2:227: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory '/home/imincik/Projects/nix/nixpkgs/code/source/build'
make: *** [Makefile:189: check] Error 2
```
