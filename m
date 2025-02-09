From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.polyfactory: 2.18.1-unstable-2024-12-22 -> 2.19.0
Date: Sun, 09 Feb 2025 14:03:39 +0000
Message-ID: <380528.c2646317484@nixpkgs.nixlore.dev>
In-Reply-To: <380528@nixpkgs.nixlore.dev>
References: <380528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380528#issuecomment-2646317484
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to build in my aarch64-darwin env.

log
```
$ nix build --file /nix/store/0b0h43qjabvb5f55fscwf20kq90air95-nixpkgs-review-3.0.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/momeemt/.cache/nixpkgs-review/pr-38052
8/nixpkgs nixpkgs-overlays=/var/folders/09/9ttjqns51hx4cl_3c96llt_r0000gp/T/tmpkif_955d' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --argstr
 local-system aarch64-darwin --argstr nixpkgs-path /Users/momeemt/.cache/nixpkgs-review/pr-380528/nixpkgs --argstr nixpkgs-config-path /var/folders/09/9ttjqns51hx4cl_3c96llt_r0000gp/T/tmper7c2zzv.nix --argstr attrs
-path /Users/momeemt/.cache/nixpkgs-review/pr-380528/attrs.nix
error: builder for '/nix/store/k45zscwapik0x35yzqdnb3amin3yhg64-python3.13-weaviate-client-4.10.4.drv' failed with exit code 1;
       last 10 log lines:
       > * Getting build dependencies for wheel...
       >
       > Traceback (most recent call last):
       >   File "/nix/store/3079564lbv43j8qdmzz263ygzmlnl1zh-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
       >     raise BackendUnavailable(
       >     ...<4 lines>...
       >     )
       > pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'
       >
       > ERROR Backend 'setuptools.build_meta' is not available.
       For full logs, run 'nix-store -l /nix/store/k45zscwapik0x35yzqdnb3amin3yhg64-python3.13-weaviate-client-4.10.4.drv'.
error: builder for '/nix/store/cdzs316y5ifz55p0dmz4rsrr9ab6an0a-python3.12-weaviate-client-4.10.4.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR mock_tests/test_collection.py::test_node_with_timeout[verbose] - SystemExit: 1
       > ERROR mock_tests/test_collection.py::test_backup_cancel_while_create_and_restore - SystemExit: 1
       > ERROR mock_tests/test_collection.py::test_grpc_retry_logic - SystemExit: 1
       > ERROR mock_tests/test_collection.py::test_grpc_forbidden_exception - SystemExit: 1
       > ERROR mock_tests/test_tenants_get.py::test_tenants_get - SystemExit: 1
       > ERROR mock_tests/test_timeouts.py::test_timeout_rest_query - SystemExit: 1
       > ERROR mock_tests/test_timeouts.py::test_timeout_rest_insert - SystemExit: 1
       > ERROR mock_tests/test_timeouts.py::test_timeout_grpc_query - SystemExit: 1
       > ERROR mock_tests/test_timeouts.py::test_timeout_grpc_insert - SystemExit: 1
       > ===== 214 passed, 1 skipped, 5 deselected, 15 warnings, 34 errors in 4.55s =====
       For full logs, run 'nix-store -l /nix/store/cdzs316y5ifz55p0dmz4rsrr9ab6an0a-python3.12-weaviate-client-4.10.4.drv'.
error: 2 dependencies of derivation '/nix/store/67sfn51p2a3w17n7rq63ykpcny11ivc0-review-shell.drv' failed to build
```
