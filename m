From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Mon, 06 May 2024 13:33:53 +0000
Message-ID: <302137.c2096034045@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2096034045
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue really seems to be about timing. The gdal build seems to break for me intermittently on nixpkgs unstable channel updates, with that same failure pattern, but that fixes itself or gets fixed within a day (or so) or with the next update to the unstable nixpkgs channnel.

Currently after a flake update
```shell
...
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/63c3a29ca82437c87573e4c6919b09a24ea61b0f' (2024-05-02)
  → 'github:nixos/nixpkgs/25865a40d14b3f9cf19f19b924e2ab4069b09588' (2024-05-05)
...
```
my configuration fails to build gdal again and so does `nix build github:nixos/nixpkgs/nixos-unstable#gdal`.
```shell
$ nix build github:nixos/nixpkgs/nixos-unstable#gdal
error: builder for '/nix/store/dfbv5x2jfk06pgxh8n4v5cyyzx85j34i-gdal-3.8.5.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_1 - AssertionError: Bad checksum
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_2 - AssertionError: Bad checksum
       > FAILED utilities/test_gdal_translate_lib.py::test_gdal_translate_lib_11 - AssertionError: Bad checksum
       > FAILED utilities/test_gdallocationinfo.py::test_gdallocationinfo_6 - AssertionError: assert 'Value: 130' in 'Report:\n  Location: (10P,10L)\n  B...
       > FAILED utilities/test_gdalmdimtranslate_lib.py::test_gdalmdimtranslate_classic_to_classic - AssertionError: assert 0 == 4672
       > FAILED utilities/test_gdalwarp.py::test_gdalwarp_40 - AssertionError: assert 0 == 237
       > FAILED pyscripts/test_gdallocationinfo_py.py::test_gdallocationinfo_py_6 - AssertionError: assert 'Value: 130' in 'Report:\n  Location: (10P,10L)\n  B...
       > = 37 failed, 11733 passed, 1352 skipped, 6 deselected, 6 xfailed, 43 warnings in 466.05s (0:07:46) =
       > 100 - done.
       > /nix/store/558iw5j1bk7z6wrg8cp96q2rx03jqj1v-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/dfbv5x2jfk06pgxh8n4v5cyyzx85j34i-gdal-3.8.5.drv'.
```
But i wouldn't bet on that being reproducible tomorrow or even in a few hours
