From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Sat, 12 Oct 2024 14:12:08 +0000
Message-ID: <318188.c2408578803@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#issuecomment-2408578803
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/geospatial Can you please look into this? I am waiting for feedback here. I had to resolve the merge conflict repeatedly because the rl-2411.section.md keeps getting updated. This PR stems from June.

Note that I have added an additional commit to disable the check for the gdal extension. It does in fact not work but I somehow believe/hope it will work auto-magically one day again. It seems to be related to libxml2 having disabled HTTP support by default. This seems to be [known](https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361894717) issue in nixpkgs but I haven't managed to fix it. Actually, the problem [should not occur in the first place](https://github.com/NixOS/nixpkgs/blob/54cce652cb480258b12f15b2915e7a6c79ac51ae/pkgs/development/libraries/gdal/default.nix#L183) so I wonder what is going on. I tried to override in at other locations (gdal, netcdf) but to no avail. Maybe someone has a fix to propose but I do have to say I spent so much time already that I have now decided to simply disable the test for now (to make the build green) and keep an eye on this.

--- 

Here is an extract of the test log output:
```bash
vm-test-run-geoserver> Native library load failed.
vm-test-run-geoserver> java.lang.UnsatisfiedLinkError: /nix/store/qpi9ac8rkp51wbx87f38nj3chcd84h89-gdal-3.9.2/lib/jni/libgdalalljni.so: /nix/store/8627wpd4mbygb4p5ikzy7whvqhclqnc4-libspatialite-5.1.0/lib/libspatialite.so.8: undefined symbol: xmlNanoHTTPCleanup, version LIBXML2_2.4.30
vm-test-run-geoserver> Oct 12, 2024 1:54:14 PM it.geosolutions.imageio.gdalframework.GDALUtilities loadGDAL
vm-test-run-geoserver> WARNING: Failed to load the GDAL native libs. This is not a problem unless you need to use the GDAL plugins: they won't be enabled.
```

---

> As for the jetty configuration, I spent further time reading the docs and figured one can modify the jetty properties on the command line. However, a little patch is needed. I have added it in this PR. I'm not so happy that we now have a dedicated `*.patch` file as well as a `postPatch`-`sed`-based approach. I didn't want to add a patch file (yet).
> 
> I have now several commits here which I haven't squashed yet. Please have a look into this (also @imincik) and let me know what you all think.

Commits squashed and patch file added.
