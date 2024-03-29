From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Fri, 29 Mar 2024 17:04:14 +0000
Message-ID: <293107.c2027497208@nixpkgs.nixlore.dev>
In-Reply-To: <293107@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#issuecomment-2027497208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e Thank you! Now, do you have an idea how I can enable or disable tests by platform? The failing tests (for me) are expecting Apple hardware.

the tests seem kind of broken given they are running on linux. i'd just disable them outright and report the issue upstream.
can disable all tests in a file via:

```nix
 disabledTestPaths = [
    "tests/test_coverup_35.py"
    "tests/test_coverup_42.py"
    "tests/test_coverup_43.py"
  ];
```

or just specific tests using `disabledTests`.

and to just use a platform can do

```nix
disabledTests = [ ... ] ++ lib.optionals stdenv.isDarwin [ disabled tests for darwin ];
```
