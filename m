From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Thu, 09 May 2024 13:16:20 +0000
Message-ID: <302137.c2102641686@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2102641686
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fails as well, with a similar pattern of failed tests
```
error: builder for '/nix/store/lny9h62428a3dks9m2k3hvmj9mk1zs5x-gdal-3.8.5.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_1 - AssertionError: Bad checksum
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_2 - AssertionError: Bad checksum
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_11 - AssertionError: Bad checksum
       > FAILED utilities/test_gdallocationinfo.py::test_gdallocationinfo_6 - AssertionError: assert 'Value: 130' in 'Report:\n  Location: (10P,10L)\n  B...
       > FAILED utilities/test_gdalmdimtranslate_lib.py::test_gdalmdimtranslate_classic_to_classic - AssertionError: assert 0 == 4672
       > FAILED utilities/test_gdalwarp.py::test_gdalwarp_40 - AssertionError: assert 0 == 237
       > FAILED pyscripts/test_gdallocationinfo_py.py::test_gdallocationinfo_py_6 - AssertionError: assert 'Value: 130' in 'Report:\n  Location: (10P,10L)\n  B...
       > = 32 failed, 11708 passed, 1382 skipped, 6 deselected, 6 xfailed, 40 warnings in 325.91s (0:05:25) =
       > 100 - done.
       > /nix/store/nkskw6n4swnlxjrwv47mpb4a4h8r85wg-stdenv-linux/setup: line 1561: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/lny9h62428a3dks9m2k3hvmj9mk1zs5x-gdal-3.8.5.drv'.
```
most of the failed tests seem to concern file i/o operations and checksums of the different files involved in i/o operations :eyes:. This might actually be a filesystem specific bug, considering this machine is set up with bcachefs.
That still doesn't quite explain why the test phase only failed intermittently, but it's another lead but not really an issue with nixpkgs anymore. I'll need to try that later on a machine with a different filesystem.
