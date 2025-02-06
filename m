From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Thu, 06 Feb 2025 07:18:11 +0000
Message-ID: <375449.c2639018593@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2639018593
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this PR is breaking spatialite_tools

```
make[1]: Leaving directory '/build/spatialite-tools-5.1.0a'
make: *** [Makefile:525: all] Error 2
error: build of '/nix/store/qhwg2l5nzdaagdfrnyvz9ipiiyiva4a2-spatialite-tools-5.1.0a.drv' on 'ssh-ng://im-builder.tail6adb8.ts.net' failed: builder for '/nix/store/qhwg2l5nzdaagdfrnyvz9ipiiyiva4a2-spatialite-tools-5.1.0a.drv' failed with exit code 2;
       last 25 log lines:
       >     inlined from 'openShpWrite' at shp_sanitize.c:1921:4,
       >     inlined from 'do_repair_shapefile' at shp_sanitize.c:3725:5:
       > /nix/store/6aci60gk5wj4bjj1rygzbkc6ximmsm17-glibc-2.40-66-dev/include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output 32 or more bytes (assuming 1055) into a destination of size 1024
       >    30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    31 |                                   __glibc_objsize (__s), __fmt,
       >       |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    32 |                                   __va_arg_pack ());
       >       |                                   ~~~~~~~~~~~~~~~~~
       > shp_sanitize.c: In function 'do_repair_shapefile':
       > shp_sanitize.c:1912:45: warning: '%s' directive writing up to 1023 bytes into a region of size 1008 []
       >  1912 |           sprintf (errMsg, "unable to open '%s' for writing: %s", xpath,
       >       |                                             ^~                    ~~~~~
       > In function 'sprintf',
       >     inlined from 'openShpWrite' at shp_sanitize.c:1912:4,
       >     inlined from 'do_repair_shapefile' at shp_sanitize.c:3725:5:
       > /nix/store/6aci60gk5wj4bjj1rygzbkc6ximmsm17-glibc-2.40-66-dev/include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output 32 or more bytes (assuming 1055) into a destination of size 1024
       >    30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    31 |                                   __glibc_objsize (__s), __fmt,
       >       |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    32 |                                   __va_arg_pack ());
       >       |                                   ~~~~~~~~~~~~~~~~~
       > make[1]: Leaving directory '/build/spatialite-tools-5.1.0a'
       > make: *** [Makefile:525: all] Error 2
       For full logs, run 'nix log /nix/store/qhwg2l5nzdaagdfrnyvz9ipiiyiva4a2-spatialite-tools-5.1.0a.drv'.
error: builder for '/nix/store/qhwg2l5nzdaagdfrnyvz9ipiiyiva4a2-spatialite-tools-5.1.0a.drv' failed with exit code 1
```

and possibly breaking otb as well.

Also, I see many packages broken on darwin . @GaetanLepage , did you broken packages reported by your nixpkgs-review properly ? Look to me that we should consider to revert this PR
