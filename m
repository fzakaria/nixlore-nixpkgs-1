From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: matrix-synapse (unwrapped)
Date: Mon, 06 Jan 2025 05:37:59 +0000
Message-ID: <369303.c2572314263@nixpkgs.nixlore.dev>
In-Reply-To: <369303@nixpkgs.nixlore.dev>
References: <369303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369303#issuecomment-2572314263
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more tests started breaking.

Log
```plain
…
========================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/unittest/mock.py", line 1861, in _inner
    return f(*args, **kw)
  File "/build/source/tests/http/test_proxyagent.py", line 869, in test_proxy_with_http_scheme
    self.assertEqual(proxy_ep._hostStr, "proxy.com")
builtins.AttributeError: 'HostnameEndpoint' object has no attribute '_hostStr'

tests.http.test_proxyagent.MatrixFederationAgentTests.test_proxy_with_http_scheme
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/unittest/mock.py", line 1861, in _inner
    return f(*args, **kw)
  File "/build/source/tests/http/test_proxyagent.py", line 857, in test_proxy_with_no_scheme
    self.assertEqual(proxy_ep._hostStr, "proxy.com")
builtins.AttributeError: 'HostnameEndpoint' object has no attribute '_hostStr'

tests.http.test_proxyagent.MatrixFederationAgentTests.test_proxy_with_no_scheme
===============================================================================
[ERROR]
Traceback (most recent call last):
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/unittest/mock.py", line 1861, in _inner
    return f(*args, **kw)
  File "/build/source/tests/http/test_proxyagent.py", line 876, in test_proxy_with_https_scheme
    self.assertEqual(proxy_ep._wrappedEndpoint._hostStr, "proxy.com")
builtins.AttributeError: 'HostnameEndpoint' object has no attribute '_hostStr'

tests.http.test_proxyagent.MatrixFederationAgentTests.test_proxy_with_https_scheme
-------------------------------------------------------------------------------
Ran 3914 tests in 210.400s

FAILED (skips=181, errors=3, successes=3730)
```
(That's with a workaround for the breakage in the initial report, so that's still present but doesn't appear here.)

[Edit:] This breakage (but not the one in the original issue) is fixed by https://github.com/NixOS/nixpkgs/pull/371815
