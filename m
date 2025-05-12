From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] poppler: 24.02.0 -> 25.05.0
Date: Mon, 12 May 2025 23:04:33 +0000
Message-ID: <405646.c2874411016@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646#issuecomment-2874411016
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdal` fails on aarch64-linux currently, while running its tests. Reverting the gdal and poppler bumps from here brings me back with the old hash (that got built on cache.nixos.org).

With the gdal and poppler bump, the test fails like this:
```
=================================== FAILURES ===================================
_______________________ test_pdf_extra_rasters[POPPLER] ________________________

poppler_or_pdfium = 'POPPLER'

    @pytest.mark.skipif(
        not gdaltest.vrt_has_open_support(),
        reason="VRT driver open missing",
    )
    def test_pdf_extra_rasters(poppler_or_pdfium):
        subbyte = """<VRTDataset rasterXSize="10" rasterYSize="10">
      <SRS>PROJCS["NAD27 / UTM zone 11N",GEOGCS["NAD27",DATUM["North_American_Datum_1927",SPHEROID["Clarke 1866",6378206.4,294.9786982139006,AUTHORITY["EPSG","7008"]],AUTHORITY["EPSG","6267"]],PRIMEM["Greenwich",0],UNIT["degree",0.0174532925199433],AUTHORITY["EPSG","4267"]],PROJECTION["Transverse_Mercator"],PARAMETER["latitude_of_origin",0],PARAMETER["central_meridian",-117],PARAMETER["scale_factor",0.9996],PARAMETER["false_easting",500000],PARAMETER["false_northing",0],UNIT["metre",1,AUTHORITY["EPSG","9001"]],AUTHORITY["EPSG","26711"]]</SRS>
      <GeoTransform>  4.4102000000000000e+05,  6.0000000000000000e+01,  0.0000000000000000e+00,  3.7510200000000000e+06,  0.0000000000000000e+00, -6.0000000000000000e+01</GeoTransform>
      <Metadata>
        <MDI key="AREA_OR_POINT">Area</MDI>
      </Metadata>
      <Metadata domain="IMAGE_STRUCTURE">
        <MDI key="INTERLEAVE">BAND</MDI>
      </Metadata>
      <VRTRasterBand dataType="Byte" band="1">
        <Metadata />
        <ColorInterp>Gray</ColorInterp>
        <SimpleSource>
          <SourceFilename relativeToVRT="1">../data/byte.tif</SourceFilename>
          <SourceBand>1</SourceBand>
          <SourceProperties RasterXSize="20" RasterYSize="20" DataType="Byte" BlockXSize="20" BlockYSize="20" />
          <SrcRect xOff="5" yOff="5" xSize="10" ySize="10" />
          <DstRect xOff="0" yOff="0" xSize="10" ySize="10" />
        </SimpleSource>
      </VRTRasterBand>
    </VRTDataset>"""
    
        f = open("tmp/subbyte.vrt", "wt")
        f.write(subbyte)
        f.close()
    
        options = [
            "MARGIN=1",
            "DPI=300",
            "WRITE_USERUNIT=YES",
            "CLIPPING_EXTENT=440780,3750180,441860,3751260",
            "LAYER_NAME=byte_tif",
            "EXTRA_RASTERS=tmp/subbyte.vrt",
            "EXTRA_RASTERS_LAYER_NAME=subbyte",
            "OFF_LAYERS=byte_tif",
            "EXCLUSIVE_LAYERS=byte_tif,subbyte",
        ]
    
        src_ds = gdal.Open("data/byte.tif")
        ds = gdaltest.pdf_drv.CreateCopy(
            "tmp/pdf_extra_rasters.pdf", src_ds, options=options
        )
        ds = None
        src_ds = None
    
        if pdf_is_poppler() or pdf_is_pdfium():
            ds = gdal.Open("tmp/pdf_extra_rasters.pdf")
            cs = ds.GetRasterBand(1).Checksum()
            layers = ds.GetMetadata_List("LAYERS")
            ds = None
    
        gdal.GetDriverByName("PDF").Delete("tmp/pdf_extra_rasters.pdf")
        os.unlink("tmp/subbyte.vrt")
    
        if pdf_is_poppler() or pdf_is_pdfium():
            assert layers == [
                "LAYER_00_NAME=byte_tif",
                "LAYER_01_NAME=subbyte",
            ], "did not get expected layers"
        if pdf_is_poppler():
>           assert cs in (7926, 8177, 8174, 8165, 8172, 8193)
E           assert 8191 in (7926, 8177, 8174, 8165, 8172, 8193)

/build/source/build/autotest/gdrivers/pdf.py:1267: AssertionError
```
Full log at https://dpaste.com/FEK9VCZNM

Blaming that assert line in the test, I stumbled at https://github.com/OSGeo/gdal/pull/11805, suggesting this needs to be updated from time to time, depending on the poppler version being used?!

Why does it only happen on aarch64-linux? I have no clue…
