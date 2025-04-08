From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Tue, 08 Apr 2025 08:07:21 +0000
Message-ID: <395174.c2785594185@nixpkgs.nixlore.dev>
In-Reply-To: <395174@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174#issuecomment-2785594185
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems polars is now a test dependency
```
 > =========================== short test summary info ============================
       > FAILED tests/test_checkpoint.py::test_refresh_snapshot_after_log_cleanup_3057 - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_merge.py::test_merge - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_stats.py::test_stats_usage_3201 - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_threaded.py::test_multithreaded_write_using_table - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_threaded.py::test_multithreaded_write_using_path - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_writer.py::test_write_structs - ModuleNotFoundError: No module named 'polars'
       > FAILED tests/test_writer.py::test_write_type_coercion_predicate - ModuleNotFoundError: No module named 'polars'
       > = 7 failed, 474 passed, 4 skipped, 42 deselected, 109 warnings in 121.86s (0:02:01) =
```

but, I don't think its a runtime depencency. So adding it to `nativeCheckInputs` should be correct.
