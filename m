From: "schrobingus" <schrobingus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rioxarray: disable failing tests on aarch64-linux
Date: Fri, 02 Aug 2024 04:49:03 +0000
Message-ID: <320524.c2264545445@nixpkgs.nixlore.dev>
In-Reply-To: <320524@nixpkgs.nixlore.dev>
References: <320524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320524#issuecomment-2264545445
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out these were the exact same tests failing, both `test_clip_geojson` and `test_open_rasterio_mask_chunk_clip`, which, if not a universal issue with the tests, would imply that this is rather an architecture issue. I'll submit a quick change via PR and notify said issue in the rioxarray repository about this.

```
=========================== short test summary info ============================
FAILED test/integration/test_integration__io.py::test_open_rasterio_mask_chunk_clip - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_rasterio-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_rasterio-False] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func1-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func1-False] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func2-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func2-False] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func3-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func3-False] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func4-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func4-False] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func5-True] - AssertionError:
FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func5-False] - AssertionError:
= 13 failed, 440 passed, 17 skipped, 8 deselected, 1 xfailed, 3 xpassed, 385 warnings in 13.64s =
/nix/store/89ghmy7qxyggz4sycc9qr1klinmrlgbx-stdenv-darwin/setup: line 1650: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/zcf3qwcfb8kpcxqz5h9hg5xjp3x8gh7c-python3.12-rioxarray-0.17.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func2-True] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func2-False] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func3-True] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func3-False] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func4-True] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func4-False] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func5-True] - AssertionError:
       > FAILED test/integration/test_integration_rioxarray.py::test_clip_geojson[open_func5-False] - AssertionError:
       > = 13 failed, 440 passed, 17 skipped, 8 deselected, 1 xfailed, 3 xpassed, 385 warnings in 13.64s =
```
