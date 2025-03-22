From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: symlink CLI programs to bin output on Darwin
Date: Sat, 22 Mar 2025 12:05:25 +0000
Message-ID: <391340.c2745238916@nixpkgs.nixlore.dev>
In-Reply-To: <391340@nixpkgs.nixlore.dev>
References: <391340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391340#issuecomment-2745238916
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin fails with:
```
********* Start testing of TestDatabase *********
Config: Using QtTest library 5.15.16, Qt 5.15.16 (arm64-little_endian-lp64 shared (dynamic) release build; by Clang 19.1.7 ), osx 15.3
PASS   : TestDatabase::initTestCase()
PASS   : TestDatabase::testOpen()
PASS   : TestDatabase::testSave()
PASS   : TestDatabase::testSaveAs()
FAIL!  : TestDatabase::testSignals() Compared values are not the same
   Actual   (((spyFileChanged.count()))): 0
   Expected (1)                         : 1
   Loc: [/tmp/nix-build-keepassxc-2.7.10.drv-0/source/tests/TestDatabase.cpp(169)]
PASS   : TestDatabase::testEmptyRecycleBinOnDisabled()
PASS   : TestDatabase::testEmptyRecycleBinOnNotCreated()
PASS   : TestDatabase::testEmptyRecycleBinOnEmpty()
PASS   : TestDatabase::testEmptyRecycleBinWithHierarchicalData()
PASS   : TestDatabase::testCustomIcons()
FAIL!  : TestDatabase::testExternallyModified() Compared values are not the same
   Actual   (((spyFileChanged.count()))): 0
   Expected (1)                         : 1
   Loc: [/tmp/nix-build-keepassxc-2.7.10.drv-0/source/tests/TestDatabase.cpp(288)]
PASS   : TestDatabase::cleanupTestCase()
Totals: 10 passed, 2 failed, 0 skipped, 0 blacklisted, 32680ms
********* Finished testing of TestDatabase *********


97% tests passed, 1 tests failed out of 37

Total Test time (real) =  53.88 sec

The following tests FAILED:
         32 - testdatabase (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8
```
