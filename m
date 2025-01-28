From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] pre-commit: 4.0.1 -> 4.1.0
Date: Tue, 28 Jan 2025 22:01:01 +0000
Message-ID: <375685.c2620144744@nixpkgs.nixlore.dev>
In-Reply-To: <375685@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685#issuecomment-2620144744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several tests fail because `julia` is not available.
```
=========================== short test summary info ============================
FAILED tests/languages/julia_test.py::test_julia_hook
FAILED tests/languages/julia_test.py::test_julia_hook_manifest
FAILED tests/languages/julia_test.py::test_julia_hook_args
FAILED tests/languages/julia_test.py::test_julia_hook_additional_deps
FAILED tests/languages/julia_test.py::test_julia_repo_local
FAILED tests/languages/golang_test.py::test_automatic_toolchain_switching
FAILED tests/languages/golang_test.py::test_automatic_toolchain_switching_go_fmt
====== 7 failed, 714 passed, 1 skipped, 3 xfailed, 725 warnings in 32.24s ======
```
The go tests require network access and should be disabled.
