From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Wed, 30 Jul 2025 20:50:18 +0000
Message-ID: <396295.c3137779781@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-3137779781
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see what's happening! All the plugins are incorrectly getting wrapped by [`wrapQtAppsHook`](https://github.com/NixOS/nixpkgs/blob/c9b9753503ca332332c76673f1cc63bb0bb10b3d/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L69), even though they aren't actually executables!

```console
$ ls -alh result/Applications/meshlab.app/Contents/PlugIns/
total 20M
dr-xr-xr-x 124 root wheel 3.9K Dec 31  1969 .
dr-xr-xr-x   8 root wheel  256 Dec 31  1969 ..
-r-xr-xr-x   1 root wheel  83K Dec 31  1969 .libdecorate_background.so-wrapped
-r-xr-xr-x   1 root wheel 263K Dec 31  1969 .libdecorate_base.so-wrapped
-r-xr-xr-x   1 root wheel 260K Dec 31  1969 .libdecorate_raster_proj.so-wrapped
-r-xr-xr-x   1 root wheel 193K Dec 31  1969 .libdecorate_shadow.so-wrapped
-r-xr-xr-x   1 root wheel 662K Dec 31  1969 .libedit_align.so-wrapped
-r-xr-xr-x   1 root wheel 114K Dec 31  1969 .libedit_manipulators.so-wrapped
-r-xr-xr-x   1 root wheel  76K Dec 31  1969 .libedit_measure.so-wrapped
-r-xr-xr-x   1 root wheel 284K Dec 31  1969 .libedit_paint.so-wrapped
-r-xr-xr-x   1 root wheel 204K Dec 31  1969 .libedit_pickpoints.so-wrapped
-r-xr-xr-x   1 root wheel 137K Dec 31  1969 .libedit_point.so-wrapped
-r-xr-xr-x   1 root wheel 233K Dec 31  1969 .libedit_quality.so-wrapped
-r-xr-xr-x   1 root wheel 261K Dec 31  1969 .libedit_referencing.so-wrapped
-r-xr-xr-x   1 root wheel  99K Dec 31  1969 .libedit_sample.so-wrapped
-r-xr-xr-x   1 root wheel 127K Dec 31  1969 .libedit_select.so-wrapped
-r-xr-xr-x   1 root wheel 145K Dec 31  1969 .libfilter_ao.so-wrapped
-r-xr-xr-x   1 root wheel 114K Dec 31  1969 .libfilter_camera.so-wrapped
-r-xr-xr-x   1 root wheel 321K Dec 31  1969 .libfilter_clean.so-wrapped
-r-xr-xr-x   1 root wheel 152K Dec 31  1969 .libfilter_color_projection.so-wrapped
-r-xr-xr-x   1 root wheel 246K Dec 31  1969 .libfilter_colorproc.so-wrapped
-r-xr-xr-x   1 root wheel 269K Dec 31  1969 .libfilter_create.so-wrapped
-r-xr-xr-x   1 root wheel 116K Dec 31  1969 .libfilter_createiso.so-wrapped
-r-xr-xr-x   1 root wheel 145K Dec 31  1969 .libfilter_developability.so-wrapped
-r-xr-xr-x   1 root wheel 232K Dec 31  1969 .libfilter_dirt.so-wrapped
-r-xr-xr-x   1 root wheel 100K Dec 31  1969 .libfilter_embree.so-wrapped
-r-xr-xr-x   1 root wheel 178K Dec 31  1969 .libfilter_fractal.so-wrapped
-r-xr-xr-x   1 root wheel 297K Dec 31  1969 .libfilter_func.so-wrapped
-r-xr-xr-x   1 root wheel 193K Dec 31  1969 .libfilter_geodesic.so-wrapped
-r-xr-xr-x   1 root wheel 440K Dec 31  1969 .libfilter_icp.so-wrapped
-r-xr-xr-x   1 root wheel 328K Dec 31  1969 .libfilter_img_patch_param.so-wrapped
-r-xr-xr-x   1 root wheel 214K Dec 31  1969 .libfilter_layer.so-wrapped
-r-xr-xr-x   1 root wheel 204K Dec 31  1969 .libfilter_measure.so-wrapped
-r-xr-xr-x   1 root wheel 1.3M Dec 31  1969 .libfilter_meshing.so-wrapped
-r-xr-xr-x   1 root wheel 290K Dec 31  1969 .libfilter_mls.so-wrapped
-r-xr-xr-x   1 root wheel 966K Dec 31  1969 .libfilter_plymc.so-wrapped
-r-xr-xr-x   1 root wheel 168K Dec 31  1969 .libfilter_qhull.so-wrapped
-r-xr-xr-x   1 root wheel  91K Dec 31  1969 .libfilter_quality.so-wrapped
-r-xr-xr-x   1 root wheel 159K Dec 31  1969 .libfilter_sample_gpu.so-wrapped
-r-xr-xr-x   1 root wheel  55K Dec 31  1969 .libfilter_sample.so-wrapped
-r-xr-xr-x   1 root wheel 607K Dec 31  1969 .libfilter_sampling.so-wrapped
-r-xr-xr-x   1 root wheel 559K Dec 31  1969 .libfilter_screened_poisson.so-wrapped
-r-xr-xr-x   1 root wheel 196K Dec 31  1969 .libfilter_sdfgpu.so-wrapped
-r-xr-xr-x   1 root wheel 229K Dec 31  1969 .libfilter_select.so-wrapped
-r-xr-xr-x   1 root wheel 253K Dec 31  1969 .libfilter_sketchfab.so-wrapped
-r-xr-xr-x   1 root wheel 1.7M Dec 31  1969 .libfilter_texture_defragmentation.so-wrapped
-r-xr-xr-x   1 root wheel 757K Dec 31  1969 .libfilter_texture.so-wrapped
-r-xr-xr-x   1 root wheel 265K Dec 31  1969 .libfilter_trioptimize.so-wrapped
-r-xr-xr-x   1 root wheel 331K Dec 31  1969 .libfilter_unsharp.so-wrapped
-r-xr-xr-x   1 root wheel 705K Dec 31  1969 .libfilter_voronoi.so-wrapped
-r-xr-xr-x   1 root wheel  96K Dec 31  1969 .libio_3ds.so-wrapped
-r-xr-xr-x   1 root wheel 1.1M Dec 31  1969 .libio_base.so-wrapped
-r-xr-xr-x   1 root wheel 121K Dec 31  1969 .libio_bre.so-wrapped
-r-xr-xr-x   1 root wheel 366K Dec 31  1969 .libio_collada.so-wrapped
-r-xr-xr-x   1 root wheel  89K Dec 31  1969 .libio_ctm.so-wrapped
-r-xr-xr-x   1 root wheel  95K Dec 31  1969 .libio_expe.so-wrapped
-r-xr-xr-x   1 root wheel  96K Dec 31  1969 .libio_json.so-wrapped
-r-xr-xr-x   1 root wheel 207K Dec 31  1969 .libio_pdb.so-wrapped
-r-xr-xr-x   1 root wheel  84K Dec 31  1969 .libio_tri.so-wrapped
-r-xr-xr-x   1 root wheel  80K Dec 31  1969 .libio_txt.so-wrapped
-r-xr-xr-x   1 root wheel 441K Dec 31  1969 .libio_x3d.so-wrapped
-r-xr-xr-x   1 root wheel 144K Dec 31  1969 .librender_gdp.so-wrapped
-r-xr-xr-x   1 root wheel 161K Dec 31  1969 .librender_radiance_scaling.so-wrapped
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libdecorate_background.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libdecorate_base.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libdecorate_raster_proj.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libdecorate_shadow.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_align.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_manipulators.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_measure.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_paint.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_pickpoints.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_point.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_quality.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_referencing.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_sample.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libedit_select.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_ao.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_camera.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_clean.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_color_projection.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_colorproc.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_create.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_createiso.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_developability.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_dirt.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_embree.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_fractal.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_func.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_geodesic.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_icp.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_img_patch_param.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_layer.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_measure.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_meshing.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_mls.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_plymc.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_qhull.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_quality.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_sample_gpu.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_sample.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_sampling.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_screened_poisson.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_sdfgpu.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_select.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_sketchfab.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_texture_defragmentation.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_texture.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_trioptimize.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_unsharp.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libfilter_voronoi.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_3ds.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_base.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_bre.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_collada.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_ctm.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_expe.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_json.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_pdb.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_tri.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_txt.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 libio_x3d.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 librender_gdp.so
-r-xr-xr-x   1 root wheel  17K Dec 31  1969 librender_radiance_scaling.so
```

The hook is looking for anything that has execute permission and is either an ELF or Mach-O file. Libraries have execute permission too, but normally that isn't an issue since the hook looks in `$out/bin` and not `$out/lib`… except that it also looks inside the entirety of `$out/Applications`, and doesn't limit itself to the app's `Contents/MacOS` subfolder.

Ideally the hook should probably be updated to make sure it's looking at actual executables, or at least limit itself to the `MacOS` folders of apps. But that's going to be somewhat more involved, and will cause rebuilds for everything using the hook. Best bet for now is probably to [set `dontWrapQtApps` and manually `wrapQtApp` just the actual program](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies), at least on macOS/Darwin.
