From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.13.0 -> 3.13.1
Date: Sun, 16 Mar 2025 12:57:00 +0000
Message-ID: <386824.c2727382777@nixpkgs.nixlore.dev>
In-Reply-To: <386824@nixpkgs.nixlore.dev>
References: <386824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386824#issuecomment-2727382777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by `gdal` failing to build:
```
=================================== FAILURES ===================================
_________________________ test_ogr_geos_pointzm_empty __________________________

    @pytest.mark.require_geos(3, 12)
    def test_ogr_geos_pointzm_empty():

        g1 = ogr.CreateGeometryFromWkt("POINT ZM EMPTY")

        g2 = g1.Union(g1)

        # GEOS 3.12 returns MULTIPOINT ZM EMPTY, but also accept POINT ZM EMPTY
        # to be future proof...
>       assert g2.ExportToIsoWkt() in ("MULTIPOINT ZM EMPTY", "POINT ZM EMPTY")
E       AssertionError: assert 'POINT EMPTY' in ('MULTIPOINT ZM EMPTY', 'POINT ZM EMPTY')
E        +  where 'POINT EMPTY' = ExportToIsoWkt()
E        +    where ExportToIsoWkt = <osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffed99d6130> >.ExportToIsoWkt

/build/source/build/autotest/ogr/ogr_geos.py:334: AssertionError
=============================== warnings summary ===============================
osr/osr_xml.py::test_osr_xml_2
  /build/source/build/autotest/osr/osr_xml.py:184: DeprecationWarning: 'count' is passed as positional argument
    got = re.sub(r' gml:id="[^"]*"', "", got, 0)

osr/osr_xml.py::test_osr_xml_2
  /build/source/build/autotest/osr/osr_xml.py:185: DeprecationWarning: 'count' is passed as positional argument
    expected = re.sub(r' gml:id="[^"]*"', "", expected, 0)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ogr/ogr_geos.py::test_ogr_geos_pointzm_empty - AssertionError: assert 'POINT EMPTY' in ('MULTIPOINT ZM EMPTY', 'POINT ZM EMPTY')
 +  where 'POINT EMPTY' = ExportToIsoWkt()
 +    where ExportToIsoWkt = <osgeo.ogr.Geometry; proxy of <Swig Object of type 'OGRGeometryShadow *' at 0x7ffed99d6130> >.ExportToIsoWkt
= 1 failed, 14007 passed, 1514 skipped, 21 deselected, 6 xfailed, 2 warnings in 952.90s (0:15:52) =
```
