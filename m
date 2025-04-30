From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] canaille: 0.0.57 -> 0.0.74
Date: Wed, 30 Apr 2025 08:44:46 +0000
Message-ID: <402797.c2841254526@nixpkgs.nixlore.dev>
In-Reply-To: <402797@nixpkgs.nixlore.dev>
References: <402797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402797#issuecomment-2841254526
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`matrix-synapse` build fails with the following:

```
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/source/tests/rest/client/test_login.py", line 1316, in test_login_aud_no_config
    self.assertEqual(
  File "/nix/store/pj3pzycszazvw73v66a2yq3k11hld846-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/trial/_synctest.py", line 444, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 885, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 1251, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: "JWT validation failed: invalid_claim: Invalid claim 'aud'" != 'JWT validation failed: invalid_claim: Invalid claim "aud"'
- JWT validation failed: invalid_claim: Invalid claim 'aud'
?                                                     ^   ^
+ JWT validation failed: invalid_claim: Invalid claim "aud"
?                                                     ^   ^


tests.rest.client.test_login.JWTTestCase.test_login_aud_no_config
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/source/tests/rest/client/test_login.py", line 1297, in test_login_aud
    self.assertEqual(
  File "/nix/store/pj3pzycszazvw73v66a2yq3k11hld846-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/trial/_synctest.py", line 444, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 885, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 1251, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: "JWT validation failed: invalid_claim: Invalid claim 'aud'" != 'JWT validation failed: invalid_claim: Invalid claim "aud"'
- JWT validation failed: invalid_claim: Invalid claim 'aud'
?                                                     ^   ^
+ JWT validation failed: invalid_claim: Invalid claim "aud"
?                                                     ^   ^


tests.rest.client.test_login.JWTTestCase.test_login_aud
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/build/source/tests/rest/client/test_login.py", line 1265, in test_login_iss
    self.assertEqual(
  File "/nix/store/pj3pzycszazvw73v66a2yq3k11hld846-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/trial/_synctest.py", line 444, in assertEqual
    super().assertEqual(first, second, msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 885, in assertEqual
    assertion_func(first, second, msg=msg)
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/unittest/case.py", line 1251, in assertMultiLineEqual
    self.fail(self._formatMessage(msg, standardMsg))
twisted.trial.unittest.FailTest: "JWT validation failed: invalid_claim: Invalid claim 'iss'" != 'JWT validation failed: invalid_claim: Invalid claim "iss"'
- JWT validation failed: invalid_claim: Invalid claim 'iss'
?                                                     ^   ^
+ JWT validation failed: invalid_claim: Invalid claim "iss"
?                                                     ^   ^


tests.rest.client.test_login.JWTTestCase.test_login_iss
-------------------------------------------------------------------------------
Ran 4015 tests in 111.460s

FAILED (skips=166, failures=3, successes=3846)
```

I think it's a quotation difference in the error error messages returned by `authlib`, and the `matrix-synapse` test suite hardcoding one of them. This probably should be changed to not directly compare strings upstream, I assume other distros will run into this as well once bumping authlib.
