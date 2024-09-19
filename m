From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] duckdb: 1.0.0 -> 1.1.1
Date: Thu, 19 Sep 2024 17:24:11 +0000
Message-ID: <341169.c2361781825@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169#issuecomment-2361781825
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not finish running nixpkgs-review because builds are bit too spicy for my hardware. But even for the bits I managed to execute I've encountered some test failures:

```
error: builder for '/nix/store/dijhzl7r7rvygs87y8vr2vd95kkhqi0r-python3.12-duckdb-engine-0.13.2.drv' failed with exit code 1;
       last 10 log lines:
       >     - 1 passing examples, 0 failing examples, 0 invalid examples
       >     - Tried 1 shrinks of which 2 were successful
       >
       >   - Stopped because test was flaky
       >
       >
       > =========================== short test summary info ============================
       > FAILED duckdb_engine/tests/test_basic.py::test_simple_string - hypothesis.errors.FlakyFailure: Hypothesis test_simple_string(s='\x11$Ù') p...
       > FAILED duckdb_engine/tests/test_basic.py::test_with_cache - sqlalchemy.exc.OperationalError: (duckdb.duckdb.ConnectionException) Connec...
       > = 2 failed, 35 passed, 35 skipped, 2 deselected, 105 warnings in 62.52s (0:01:02) =
       For full logs, run 'nix log /nix/store/dijhzl7r7rvygs87y8vr2vd95kkhqi0r-python3.12-duckdb-engine-0.13.2.drv'.
error: builder for '/nix/store/1xm6cjdns1n90mvgi1zjws3bd5pqa9qm-python3.11-duckdb-engine-0.13.2.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   - Stopped because nothing left to do
       >
       >
       > =========================== short test summary info ============================
       > FAILED duckdb_engine/tests/test_basic.py::test_simple_string - hypothesis.errors.FlakyFailure: Hypothesis test_simple_string(s='^-') produ...
       > FAILED duckdb_engine/tests/test_basic.py::test_with_cache - sqlalchemy.exc.OperationalError: (duckdb.duckdb.ConnectionException) Connec...
       > FAILED duckdb_engine/tests/test_datatypes.py::test_all_types_reflection - AssertionError: varint
       > FAILED duckdb_engine/tests/test_datatypes.py::test_nested_types - KeyError: 'key'
       > = 4 failed, 50 passed, 35 skipped, 4 deselected, 42 warnings in 125.98s (0:02:05) =
       For full logs, run 'nix log /nix/store/1xm6cjdns1n90mvgi1zjws3bd5pqa9qm-python3.11-duckdb-engine-0.13.2.drv'.
error: 1 dependencies of derivation '/nix/store/s1bzgi6n82njnzkb15nfxr4qxvs7hanc-python3.11-jupysql-0.10.13.drv' failed to build
```

Other than that diff looks good to me. I think the main question really is about the potential regressions (reported 18 failing builds).
