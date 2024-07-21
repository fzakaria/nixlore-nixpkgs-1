From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rioxarray: 0.15.7 -> 0.17.0
Date: Sun, 21 Jul 2024 21:52:43 +0000
Message-ID: <328941.c2241785371@nixpkgs.nixlore.dev>
In-Reply-To: <328941@nixpkgs.nixlore.dev>
References: <328941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328941#issuecomment-2241785371
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
python3.11-rio-tiler>             with pytest.raises(rioxarray.exceptions.OneDimensionalRaster) as error:
python3.11-rio-tiler>                 dst.tile(tile.x, tile.y, zoom, auto_expand=False)
python3.11-rio-tiler> >           assert (
python3.11-rio-tiler>                 str(error.value)
python3.11-rio-tiler>                 == "At least one of the clipped raster x,y coordinates has only one point."
python3.11-rio-tiler>             )
python3.11-rio-tiler> E           AssertionError: assert 'At least one...e this error.' == 'At least one...ly one point.'
python3.11-rio-tiler> E
python3.11-rio-tiler> E             Skipping 59 identical leading characters in diff, use -v to show
python3.11-rio-tiler> E             -  one point.
python3.11-rio-tiler> E             +  one point.. Set allow_one_dimensional_raster=True to disable this error.
python3.11-rio-tiler> tests/test_io_xarray.py:57: AssertionError
...
       > FAILED tests/test_io_xarray.py::test_xarray_reader - AssertionError: assert 'At least one...e this error.' == 'At least one...ly...
       > ================= 1 failed, 267 passed, 13 warnings in 30.23s ==================
```

There is a fix https://github.com/cogeotiff/rio-tiler/commit/7a36ed58b649d2f4d644f280b54851ecb7ffa4e9
