From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.8.21 -> 0.8.28; fix build
Date: Tue, 31 Dec 2024 12:00:37 +0000
Message-ID: <369643.c2566389767@nixpkgs.nixlore.dev>
In-Reply-To: <369643@nixpkgs.nixlore.dev>
References: <369643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369643#issuecomment-2566389767
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `aarch64-linux`:
```
[100%] Linking CXX executable solc
In file included from include/boost/test/test_tools.hpp:52,
                 from include/boost/test/unit_test.hpp:18,
                 from /build/source/test/yulPhaser/Chromosome.cpp:41:
/build/source/test/yulPhaser/Chromosome.cpp: In member function 'void solidity::phaser::test::Phaser::ChromosomeTest::makeRandom_should_use_every_possible_step_with_the_same_probabi>
/build/source/test/yulPhaser/Chromosome.cpp:88:38: error: conversion from 'double' to 'int' may change value [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#i>
   88 |         BOOST_TEST(abs(mean(samples) - expectedValue) < expectedValue * relativeTolerance);
      |                        ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/build/source/test/yulPhaser/Chromosome.cpp:89:65: error: conversion from 'double' to 'int' may change value [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#i>
   89 |         BOOST_TEST(abs(meanSquaredError(samples, expectedValue) - variance) < variance * relativeTolerance);
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
[100%] Built target solc
/build/source/test/yulPhaser/Chromosome.cpp: In member function 'void solidity::phaser::test::Phaser::ChromosomeTest::randomOptimisationStep_should_return_each_step_with_same_probab>
/build/source/test/yulPhaser/Chromosome.cpp:162:38: error: conversion from 'double' to 'int' may change value [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#>
  162 |         BOOST_TEST(abs(mean(samples) - expectedValue) < expectedValue * relativeTolerance);
      |                        ~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
/build/source/test/yulPhaser/Chromosome.cpp:163:65: error: conversion from 'double' to 'int' may change value [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#>
  163 |         BOOST_TEST(abs(meanSquaredError(samples, expectedValue) - variance) < variance * relativeTolerance);
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [test/CMakeFiles/soltest.dir/build.make:1518: test/CMakeFiles/soltest.dir/yulPhaser/Chromosome.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:785: test/CMakeFiles/soltest.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
