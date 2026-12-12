From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.grain: skip failing test
Date: Sat, 12 Dec 2026 11:43:34 +0000
Message-ID: <600757.c7650952241@nixpkgs.nixlore.dev>
In-Reply-To: <600757@nixpkgs.nixlore.dev>
References: <600757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600757#issuecomment-7650952241
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easier to just disable 4 tests

Upstream uses `@absltest.expectedFailureIf(pytest.RUN_IN_PYTEST)` for these, but because `pytest-xdist` launches workers via `python -c ...`, `sys.argv[0]` ends up being `'-c'` instead of `.../site-packages/pytest/__main__.py`, which breaks `RUN_IN_PYTEST` check `("pytest" in sys.argv[0])` (to clarify: upstream does not use `pytest-xdist` at all, they run tests via Bazel or single-process python -m pytest, which is why it works on their side)

Also upstream seems to have forgotten to mark `test_execution_summary_with_logging` with `expectedFailureIf` (unlike `test_execution_summary_with_no_logging`)
