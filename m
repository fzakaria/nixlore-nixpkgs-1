From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 14 Mar 2025 23:47:41 +0000
Message-ID: <386513.rc1996437109@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1996332961@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1996332961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1996437109
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1272,34 +1250,115 @@ when a package may need many items disabled to run the test suite.
> [...]
> +
> +- `enabledTestPaths` and `disabledTestPaths`: to specify path globs (files or directories) or test items.
> +- `enabledTests` and `disabledTests`: to specify keywords for class names or test method names.
> +- `enabledTestMarks` and `disabledTestMarks`: to specify test marks.
> +
> +"enabled" attributes define a whitelist of tests to run, while "disabled" attributes define a blacklist of tests that will not be run.
> +If the whitelist is empty, it is ignored and only the blacklist is considered.
> +If a test matches both the whitelist and blacklist, it is not run.

That sounds a lot clearer!

Nevertheless, "all tests" here might refer to "all the tests included during pytest's test discovery." If not further configured, it requires matching pytest's default test naming conventions:

```toml
[tool.pytest.ini_options]
python_files = [
    "test_*.py",
    "*_test.py",
]
python_classes = [
    "Test*",
]
pthon_functions = [
    "test*",
]
```

where `python_functions` governs module-level functions or class methods.

The `enable*` attributes are able to add tests outside such naming conventions.

Here's the documentation:
- https://docs.pytest.org/en/stable/reference/reference.html#ini-options-ref
- https://docs.pytest.org/en/stable/reference/reference.html#ini-options-ref
- https://docs.pytest.org/en/stable/example/pythoncollection.html
