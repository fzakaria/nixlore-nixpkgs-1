From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Mon, 15 Jul 2024 08:36:07 +0000
Message-ID: <327037.r2177145579@nixpkgs.nixlore.dev>
In-Reply-To: <327037@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#pullrequestreview-2177145579
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The Python package seems to need https://github.com/stp/stp/pull/455 to work:
```
>>> import stp
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/n09cfnslrhcs2rrxsgj3hssz94k320pf-stp-2.3.3/lib/python3.12/site-packages/stp/__init__.py", line 23, in <module>
    from .stp import Expr, Solver, stp, add, bitvec, bitvecs, check, model
  File "/nix/store/n09cfnslrhcs2rrxsgj3hssz94k320pf-stp-2.3.3/lib/python3.12/site-packages/stp/stp.py", line 45, in <module>
    from library_path import PATHS
```
