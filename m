From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.virtual-glob: init at 0.2.0
Date: Sun, 12 Jan 2025 17:06:58 +0000
Message-ID: <367475.c2585836433@nixpkgs.nixlore.dev>
In-Reply-To: <367475@nixpkgs.nixlore.dev>
References: <367475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367475#issuecomment-2585836433
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail on Python 3.13: https://paste.fliegendewurst.eu/wybMOb.log
```
E       AssertionError: assert ['a/b', 'a/b/...'a/b/c/d.txt'] == ['a/b', 'a/b/c']
E         
E         Left contains one more item: 'a/b/c/d.txt'
E         Use -v to get more diff
tests/test_basic.py:87: AssertionError
=========================== short test summary info ============================
FAILED tests/test_basic.py::test_baseline_pathlib[a/b/c/d.txt;**] - AssertionError: assert ['a', 'a/b', ...'a/b/c/d.txt'] == ['a', 'a/b', 'a/b/c']
FAILED tests/test_basic.py::test_baseline_pathlib[a/b/c/d.txt;a/b/**] - AssertionError: assert ['a/b', 'a/b/...'a/b/c/d.txt'] == ['a/b', 'a/b/c']
=================== 2 failed, 143 passed, 2 skipped in 0.34s ===================
```
Could put these in disabledTests = lib.optionals pythonAtLeast ...
