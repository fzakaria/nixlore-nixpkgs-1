From: "Krsnik" <Krsnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ssort: disable for >=3.13
Date: Sat, 10 May 2025 10:39:35 +0000
Message-ID: <405620.c2868733607@nixpkgs.nixlore.dev>
In-Reply-To: <405620@nixpkgs.nixlore.dev>
References: <405620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405620#issuecomment-2868733607
X-GitHub-Login: Krsnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the 2 pytest tests are failing for python 3.13 (also in their CI).

```
FAILED tests/test_builtins.py::test_no_new_builtins - AssertionError: assert not {'PythonFinalizationError', '_IncompleteInputErr...
FAILED tests/test_builtins.py::test_no_new_class_builtins - AssertionError: assert not {'__firstlineno__', '__static_attributes__'}
```

Since **ssort** is a package which sorts source code by dependent code blocks, I assumed that correctness cannot be guaranteed when new python builtins are introduced, which seems to be the case.
