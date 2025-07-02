From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: Many desktop entries for Krita & Okular
Date: Wed, 02 Jul 2025 13:32:54 +0000
Message-ID: <421790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421790
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug: Many desktop entries for Krita & Okular

I am using NixOS 25.05 and Gnome/XORG.

When I click any file, and then `"Open with"`, I see many many entries for Krita & Okular, this is a bit disturbing:

![Image](https://github.com/user-attachments/assets/a53f1cb6-2ffe-4cac-9ac4-373fef0eec20)
![Image](https://github.com/user-attachments/assets/8e7f5d29-90bc-4a54-80eb-ff997dbc01c9)

I think the problem is how those two applications are packaged.

Maybe this helps, try the following commands and check the output:

`find /nix/store -name "okular*.desktop"`

```
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_ghostview.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_fb.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_md.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_epub.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_kimgio.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_mobi.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_xps.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_comicbook.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_pdf.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_fax.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_dvi.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_djvu.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_tiff.desktop
/nix/store/2m6n5kmf6q5pnagkr0b5nz9ssx4ywqs5-okular-25.04.2/share/applications/okularApplication_txt.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_ghostview.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_fb.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_md.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_epub.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_kimgio.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_mobi.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_xps.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_comicbook.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_pdf.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_fax.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_dvi.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_djvu.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_tiff.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/okularApplication_txt.desktop
```

`find /nix/store -name "krita*.desktop"`

```
/nix/store/8p24q67xq592xsl0c6jimz9hxsl3m4s5-kio-5.116.0/share/kservices5/searchproviders/krita.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_channels2layers.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_plugin_importer.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_tenbrushes.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_photobash_images.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_lastdocumentsdocker.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_assignprofiledialog.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_comics_project_management_tools.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_krita_script_starter.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_colorspace.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_quick_settings_docker.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_batch_exporter.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_filtermanager.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_mixer_slider_docker.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_documenttools.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_exportlayers.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_scripter.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/krita/pykrita/kritapykrita_tenscripts.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_ora.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_heif.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_xcf.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_spriter.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_exr.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_raw.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_png.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_qimageio.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_tga.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_heightmap.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_kra.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_jp2.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_psd.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_jpeg.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_jxl.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_webp.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_brush.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_svg.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_gif.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_csv.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_krz.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_tiff.desktop
/nix/store/hqpp4zcaimj73b8m37kn4ygx5xn97lhb-krita-unwrapped-5.2.9/share/applications/krita_pdf.desktop
/nix/store/hfylsf8c1cs4x9l1yvvlrmlhrcgdbnkv-kio-6.14.0/share/kf6/searchproviders/krita.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_channels2layers.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_plugin_importer.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_tenbrushes.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_photobash_images.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_lastdocumentsdocker.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_assignprofiledialog.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_comics_project_management_tools.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_krita_script_starter.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_colorspace.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_quick_settings_docker.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_batch_exporter.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_filtermanager.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_mixer_slider_docker.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_documenttools.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_exportlayers.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_scripter.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/krita/pykrita/kritapykrita_tenscripts.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_ora.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_heif.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_xcf.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_spriter.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_exr.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_raw.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_png.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_qimageio.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_tga.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_heightmap.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_kra.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_jp2.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_psd.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_jpeg.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_jxl.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_webp.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_brush.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_svg.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_gif.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_csv.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_krz.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_tiff.desktop
/nix/store/nzag9nka1dzx032x864pi327g13845q2-krita-5.2.9/share/applications/krita_pdf.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_ora.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_heif.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_xcf.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_spriter.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_exr.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_raw.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_png.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_qimageio.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_tga.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_heightmap.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_kra.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_jp2.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_psd.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_jpeg.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_jxl.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_webp.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_brush.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_svg.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_gif.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_csv.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_krz.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_tiff.desktop
/nix/store/3p8hnv408baz9in7cm5yzxlv0apmdpam-system-path/share/applications/krita_pdf.desktop
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421790
