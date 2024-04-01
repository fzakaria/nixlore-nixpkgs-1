From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: towards fixing dependencies
Date: Mon, 01 Apr 2024 09:34:14 +0000
Message-ID: <297146.c2029482556@nixpkgs.nixlore.dev>
In-Reply-To: <297146@nixpkgs.nixlore.dev>
References: <297146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297146#issuecomment-2029482556
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium there is an upstream PR (https://github.com/google-deepmind/distrax/pull/270) fixing the issue. For now, I've opened https://github.com/NixOS/nixpkgs/pull/300648.

Note that `chex` fails to build on current nixos-unstable (d8fe5e6c92d0d190646fb9f1056741a229980089) but the version bump in this PR fixes the issue.

```shell
nix build .#python311Packages.chex
```

```text
error: builder for '/nix/store/b4736piijw4fjn89b6dbr8y39i5gvrkn-python3.11-chex-0.1.85.drv' failed with exit code 1;
       last 10 log lines:
       >
       > chex/_src/variants_test.py::CountVariantsTest::test_counters
       >   /build/source/chex/_src/variants_test.py:524: DeprecationWarning: unittest.makeSuite() is deprecated and will be removed in Python 3.13. Please use unittest.TestLoader.loadTestsFromTestCase() instead.
       >     ts = unittest.makeSuite(self.InnerTest)  # pytype: disable=module-attr
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED chex/_src/asserts_chexify_test.py::AssertsLibraryTest::test_assert_trees_all_close - AssertionError: AssertionError not raised
       > =========== 1 failed, 522 passed, 85 skipped, 54 warnings in 53.19s ============
       > /nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/b4736piijw4fjn89b6dbr8y39i5gvrkn-python3.11-chex-0.1.85.drv'.
```
