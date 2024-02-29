From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libreoffice-still: 7.5.9.2 -> 7.6.5.2, libreoffice-fresh: 7.6.4.1 -> 24.2.0.3, libreoffice-bin: 7.6.4 -> 7.6.5
Date: Thu, 29 Feb 2024 03:43:28 +0000
Message-ID: <292204.c1970342922@nixpkgs.nixlore.dev>
In-Reply-To: <292204@nixpkgs.nixlore.dev>
References: <292204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292204#issuecomment-1970342922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test case of libreoffice-still fails:
```
[_RUN_____] testFootnoteConnect::TestBody
file:///build/libreoffice-7.6.5.2//sw/qa/core/text/data//footnote-connect.fodt:
testFootnoteConnect::TestBody finished in: 326ms
porrst.cxx:85:Assertion
Test name: (anonymous namespace)::testFloattableAnchorHeight::TestBody
equality assertion failed
- Expected: 1
- Actual  : 2

Failures !!!
Run: 57   Failure total: 1   Failures: 1   Errors: 0

Error: a unit test failed, please do one of:

make CppunitTest_sw_core_text CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_sw_core_text VALGRIND=memcheck
    # for memory checking
make CppunitTest_sw_core_text DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/build/libreoffice-7.6.5.2/solenv/gbuild/CppunitTest.mk:130: /build/libreoffice-7.6.5.2/workdir/CppunitTest/sw_core_text.test] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:291: build] Error 2
```
Any ideas?
