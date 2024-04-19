From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Fri, 19 Apr 2024 07:28:37 +0000
Message-ID: <286125.c2065940972@nixpkgs.nixlore.dev>
In-Reply-To: <286125@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#issuecomment-2065940972
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286125` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.nanobind
- python312Packages.nanobind.dist

  2 packages built:

- python311Packages.nanobind
- python311Packages.nanobind.dist

protobuf build log
```
error: builder for '/nix/store/xp69yxchzp0hdy9jgfl0agmz9nq2hsqz-python3.12-protobuf-4.21.12.drv' failed with exit code 1;
       last 10 log lines:
       > google/protobuf/internal/well_known_types_test.py::TimeUtilTest::testTimestampSerializeAndParse
       >   /build/source/python/google/protobuf/internal/well_known_types.py:195: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     self.FromDatetime(datetime.datetime.utcnow())
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED google/protobuf/internal/json_format_test.py::JsonFormatTest::testInvalidOneof - AttributeError: 'JsonFormatTest' object has no attribute 'assertRaisesRegex...
       > FAILED google/protobuf/internal/json_format_test.py::JsonFormatTest::testInvalidTimestamp - AttributeError: 'JsonFormatTest' object has no attribute 'assertRaisesRegex...
       > ============= 2 failed, 900 passed, 9 skipped, 9 warnings in 7.09s =============
       > /nix/store/v5lsd029lz5lfhamivbgqyp3zdv94ah2-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/xp69yxchzp0hdy9jgfl0agmz9nq2hsqz-python3.12-protobuf-4.21.12.drv'.

```
