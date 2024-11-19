From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Tue, 19 Nov 2024 17:54:39 +0000
Message-ID: <336801.c2486384004@nixpkgs.nixlore.dev>
In-Reply-To: <336801@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#issuecomment-2486384004
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These new errors appeared
```
error: builder for '/nix/store/vp41w5311igaw6rjz98qriwk3nadfzda-python3.12-pyobjc-core-10.3.1.drv' failed with exit code 1;
       last 25 log lines:
       > test_cannot_create (PyObjCTest.test_varlist.TestVarlistVarious.test_cannot_create) ... ok
       >
       > ======================================================================
       > FAIL: testSignatureCount (PyObjCTest.test_splitsig.SplitSignatureTest.testSignatureCount) (cls='NSObject', sel=b'_ns:setObservationTrackingDictionary:')
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.12-pyobjc-core-10.3.1.drv-0/pyobjc_core-10.3.1/PyObjCTest/test_splitsig.py", line 174, in testSignatureCount
       >     self.assertEqual(
       > AssertionError: 1 != 2 : _ns:setObservationTrackingDictionary: [1:2] (b'v', b'@', b':', b'@') <objective-c class NSObject at 0x1f93a0330>
       >
       > ======================================================================
       > FAIL: testSignatureCount (PyObjCTest.test_splitsig.SplitSignatureTest.testSignatureCount) (cls='NSObject', sel=b'isNSURL::')
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-python3.12-pyobjc-core-10.3.1.drv-0/pyobjc_core-10.3.1/PyObjCTest/test_splitsig.py", line 174, in testSignatureCount
       >     self.assertEqual(
       > AssertionError: 0 != 2 : isNSURL:: [0:2] (b'B', b'@', b':') <objective-c class NSObject at 0x1f93a0330>
       >
       > ----------------------------------------------------------------------
       > Ran 3786 tests in 475.284s
       >
       > FAILED (failures=2, skipped=4, expected failures=3)
       > SUMMARY: {'count': 3786, 'fails': 2, 'errors': 0, 'xfails': 3, 'xpass': 0, 'skip': 4}
       > error: some tests failed
       > hello
       For full logs, run 'nix log /nix/store/vp41w5311igaw6rjz98qriwk3nadfzda-python3.12-pyobjc-core-10.3.1.drv'.
```
