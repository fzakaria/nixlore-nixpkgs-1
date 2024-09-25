From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geos: 3.12.2 -> 3.13.0
Date: Wed, 25 Sep 2024 06:14:20 +0000
Message-ID: <344310.c2373120231@nixpkgs.nixlore.dev>
In-Reply-To: <344310@nixpkgs.nixlore.dev>
References: <344310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344310#issuecomment-2373120231
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build gdal with this PR and it fails on following tests:
```
=================================== FAILURES ===================================
________________ test_check_geometry_equals_orientation_differs ________________

    def test_check_geometry_equals_orientation_differs():
        poly_ccw = ogr.CreateGeometryFromWkt("POLYGON ((0 0, 1 0, 1 1, 0 1, 0 0))")
        poly_cw = ogr.CreateGeometryFromWkt("POLYGON ((0 0, 0 1, 1 1, 0 1, 0 0))")

        if ogrtest.have_geos():
>           ogrtest.check_feature_geometry(poly_ccw, poly_cw)

/build/source/build/autotest/ogr/ogr_ogrtest.py:93:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/contextlib.py:81: in inner
    return func(*args, **kwds)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (<osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffedad47870> >, <osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffedad459e0> >, 0.0001)
kwds = {'_root_actual': <osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffedad45740> >, '_root...ected': <osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffedad45ce0> >, 'context': None}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: Error in vertex 2/5 exceeds tolerance.
E               Expected: POLYGON ((0 0,0 1,1 1,0 1,0 0))
E               Actual: POLYGON ((0 0,1 0,1 1,0 1,0 0))
E           assert [1.0, 0.0] == approx([0.0 ±....0 ± 1.0e-04])
E
E             comparison failed. Mismatched elements: 2 / 2:
E             Max absolute difference: 1.0
E             Max relative difference: inf
E             Index | Obtained | Expected
E             0     | 1.0      | 0.0 ± 1.0e-04
E             1     | 0.0      | 1.0 ± 1.0e-04

/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/contextlib.py:81: AssertionError
=========================== short test summary info ============================
FAILED ogr/ogr_ogrtest.py::test_check_geometry_equals_orientation_differs - AssertionError: Error in vertex 2/5 exceeds tolerance.
    Expected: POLYGON ((0 0,0 1,1 1,0 1,0 0))
    Actual: POLYGON ((0 0,1 0,1 1,0 1,0 0))
assert [1.0, 0.0] == approx([0.0 ±....0 ± 1.0e-04])

  comparison failed. Mismatched elements: 2 / 2:
  Max absolute difference: 1.0
  Max relative difference: inf
  Index | Obtained | Expected
  0     | 1.0      | 0.0 ± 1.0e-04
  1     | 0.0      | 1.0 ± 1.0e-04
= 1 failed, 12790 passed, 1418 skipped, 6 deselected, 6 xfailed in 246.52s (0:04:06) =
100 - done.
error: builder for '/nix/store/7ngzx765j6kizhwx75rip27z18ifk0j7-gdal-3.9.2.drv' failed with exit code 1;
       last 10 log lines:
       > assert [1.0, 0.0] == approx([0.0 ±....0 ± 1.0e-04])
       >
       >   comparison failed. Mismatched elements: 2 / 2:
       >   Max absolute difference: 1.0
       >   Max relative difference: inf
       >   Index | Obtained | Expected
       >   0     | 1.0      | 0.0 ± 1.0e-04
       >   1     | 0.0      | 1.0 ± 1.0e-04
       > = 1 failed, 12790 passed, 1418 skipped, 6 deselected, 6 xfailed in 246.52s (0:04:06) =
       > 100 - done.
       For full logs, run 'nix log /nix/store/7ngzx765j6kizhwx75rip27z18ifk0j7-gdal-3.9.2.drv'.
```
https://github.com/OSGeo/gdal/issues/10870
