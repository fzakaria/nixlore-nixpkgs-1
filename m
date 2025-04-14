From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice with gcc.arch set
Date: Mon, 14 Apr 2025 18:12:45 +0000
Message-ID: <398633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398633
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build with nixpkgs `gcc.arch` set

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
ArrayFunctionsTest::testArrayFormulasFODS finished in: 622ms
   [_RUN_____] ArrayFunctionsTest::testDubiousArrayFormulasFODS
   Testing load file:///build/libreoffice-24.2.7.2//sc/qa/unit/data/functions/array/dubious/fods/linest.fods:
   /build/libreoffice-24.2.7.2/sc/qa/unit/functions_test.cxx:49:ArrayFunctionsTest::testDubiousArrayFormulasFODS
   forced failure
   - Testing file:///build/libreoffice-24.2.7.2//sc/qa/unit/data/functions/array/dubious/fods/linest.fods failed, Sheet2.A39 '=O30' result: 12237.3616028623, expected: 1>
  
   ArrayFunctionsTest::testDubiousArrayFormulasFODS finished in: 46ms
   functions_test.cxx:49:Assertion
   Test name: ArrayFunctionsTest::testDubiousArrayFormulasFODS
   forced failure
   - Testing file:///build/libreoffice-24.2.7.2//sc/qa/unit/data/functions/array/dubious/fods/linest.fods failed, Sheet2.A39 '=O30' result: 12237.3616028623, expected: 1>
  
   Failures !!!
   Run: 2   Failure total: 1   Failures: 1   Errors: 0
  
   Error: a unit test failed, please do one of:
  
   make CppunitTest_sc_array_functions_test CPPUNITTRACE="gdb --args"
       # for interactive debugging on Linux
   make CppunitTest_sc_array_functions_test VALGRIND=memcheck
       # for memory checking
   make CppunitTest_sc_array_functions_test DEBUGCPPUNIT=TRUE
       # for exception catching
  
   You can limit the execution to just one particular test by:
  
   make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...
  
   make[1]: *** [/build/libreoffice-24.2.7.2/solenv/gbuild/CppunitTest.mk:130: /build/libreoffice-24.2.7.2/workdir/CppunitTest/sc_array_functions_test.test] Error 1
```

### Additional context

`testDubiousArrayFormulasFODS` tests fail.

There is some discussion about how these tests are only good on x86_64. I'm guessing they are also only good when `-march` is left as default.

https://lists.freedesktop.org/archives/libreoffice/2023-September/090892.html
https://gerrit.libreoffice.org/c/core/+/156453

And it appears that RHEL just completely skips these tests https://bodhi.fedoraproject.org/updates/FEDORA-2024-b50a172046

I'm getting around this with the following override

```nix
  libreofficeOverrides =
    libreoffice:
    libreoffice.override (old: {
      unwrapped = old.unwrapped.overrideAttrs (oldUW: {
        postPatch =
          (oldUW.postPatch or "")
          + ''
            sed -i '/CPPUNIT_TEST.testDubiousArrayFormulasFODS/d' sc/qa/unit/functions_array.cxx
          '';
      });
    });

 ... snip ...


  libreoffice-still = libreofficeOverrides prev.libreoffice-still;
  libreoffice-qt-still = libreofficeOverrides prev.libreoffice-qt-still;
  libreoffice-qt6-still = libreofficeOverrides prev.libreoffice-qt6-still;
  libreoffice-fresh = libreofficeOverrides prev.libreoffice-still;
  libreoffice-qt-fresh = libreofficeOverrides prev.libreoffice-qt-still;
  libreoffice-qt6-fresh = libreofficeOverrides prev.libreoffice-qt6-still;
  libreoffice-collabora = libreofficeOverrides prev.libreoffice-collabora;
```

If the maintiners here want to skip the tests rather than address upstream, or if I don't hear anything back for a while, I will put in a test to disable these tests when `gcc.arch` is set

Here is the relevant file https://github.com/LibreOffice/core/blob/a383d7afa4e82bea728ecddf1bc44bbd9fd0eddb/sc/qa/unit/functions_array.cxx

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-25.05beta737298.ed4a395ea001"`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

### Notify maintainers

@7c6f434c

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/398633
