From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_aiosql:_10.1_=E2=86=92_10.2,_run_more_tests,_re?= =?utf-8?q?move_pg8000_from_propagatedBuildInputs?=
Date: Sun, 10 Mar 2024 21:52:15 +0000
Message-ID: <293718.c1987374259@nixpkgs.nixlore.dev>
In-Reply-To: <293718@nixpkgs.nixlore.dev>
References: <293718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293718#issuecomment-1987374259
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the reason was that the pg8000 adapter is doing thing differently than the other adapters. pg8000 is imported (https://github.com/nackjicholson/aiosql/blob/10.1/aiosql/adapters/pg8000.py#L6), thus the placement in propagatedBuildInputs.

Thank you for the reference. However, it is imported not at the top level, but inside a function. This means the import will happen only if you explicitly selected the pg8000 backend. And if you did that, you probably have it available anyway.

I think putting pg8000 in propagatedBuildInputs is wrong, since it will make it a dependency of every package using aiosql, and not every package needs that backend.

> 2 packages failed to build:
> * oterm
> * oterm.dist

oterm fails to build with this error:
```
Checking runtime dependencies for oterm-0.1.22-py3-none-any.whl
  - aiosql<10.0,>=9.2 not satisfied by version 10.1
```
There are no backwards-incompatible changes in aiosql 10.0, despite the major version bump. Will it work if I patch that dependency in this PR?
