From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Fri, 09 Feb 2024 13:01:38 +0000
Message-ID: <285233.c1935890672@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1935890672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is actually a bad assumption in oildev's test suite rather than being Python 2's fault:

```
======================================================================
FAIL: testFnmatch (__main__.LibcTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "pyext/libc_test.py", line 116, in testFnmatch
    expected, actual, '%r %r -> got %d' % (pat, s, actual))
AssertionError: '\\' '\\' -> got 1

----------------------------------------------------------------------
Ran 13 tests in 0.001s

FAILED (failures=1)
localhost
['__init__.py', 'setup.py']
[]
[]
[]
'\xce\xbc'
μ
2
```

There's already an exception for this test for Darwin, so I guess it should really be specific to Glibc?  Although I'm not sure what the point of testing platform-specific behaviour like this is…
