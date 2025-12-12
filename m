From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Fri, 12 Dec 2025 08:04:29 +0000
Message-ID: <393261.rc2613307473@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2613307473
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -64,59 +80,142 @@ buildPythonPackage rec {
> [...]
> +    "test_solve_voltage_divider_complex"
>    ];
>  
> +  # in order to use pytest marker, we need to use ppytestFlagsArray
> +  # using pytestFlags causes `ERROR: file or directory not found: slow`
> +  pytestFlagsArray = [
> +    "-m='not slow and not not_in_ci and not regression'"
> +    "--timeout=10" # any test taking long, timouts with more than 60s

Why did the comment say "timouts with more than 60s" but the flag say `--timeout=10`?

When working on PR #452102, nixpkgs-review tests run with nixpkgs-review-gha fails to build `python313Packages.atopile` on x86_64-linux due to test timeout (https://github.com/NixOS/nixpkgs/pull/452102#issuecomment-3639267454). The following is part of the build log:
```
........................................................................ [ 93%]
.................................error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fffbeb1b4d0>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fffbe647c50>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
error uploading: HTTPSConnectionPool(host='telemetry.atopileapi.com', port=443): Max retries exceeded with url: /batch/ (Caused by NameResolutionError("<urllib3.connection.HTTPSConnection object at 0x7fffbe9c0050>: Failed to resolve 'telemetry.atopileapi.com' ([Errno -3] Temporary failure in name resolution)"))
....................................... [ 98%]
....................xxx..                                                [100%]
=================================== FAILURES ===================================
/nix/store/lcp5h087xp01smj5xjwddpnddq1lsw4d-python3.13-atopile-0.12.4/lib/python3.13/site-packages/faebryk/core/pathfinder.py:41: Failed: Timeout (>10.0s) from pytest-timeout.
=========================== short test summary info ============================
FAILED test/core/test_mif_connect.py::test_regression_rp2040_usb_diffpair - Failed: Timeout (>10.0s) from pytest-timeout.
====== 1 failed, 1345 passed, 26 skipped, 21 xfailed in 79.45s (0:01:19) =======
```
