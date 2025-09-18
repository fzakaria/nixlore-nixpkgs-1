From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Thu, 18 Sep 2025 21:56:55 +0000
Message-ID: <355116.rc2361274855@nixpkgs.nixlore.dev>
In-Reply-To: <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.patch.1338049e989e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r2361274855
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slicer3d/package.nix b/pkgs/by-name/sl/slicer3d/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +let
> +  pname = "Slicer3D";
> +  version = "5.6.2";
> +
> +  hwloc_old = hwloc.overrideAttrs (
> +    old:
> +    let
> +      hwloc_version = "1.11.9";

> I packaged it by including both an old and a new version of the library in the derivation

- https://github.com/Slicer/Slicer/issues/8050#issuecomment-2533140522

After rebasing this branch ontop of `nixos-unstable`, this is override no-longer building for me (because of more stricter automake rules in modern `autoreconfHook`?):

```
nix develop
warning: Git tree '/home/ruffsl/git/NixOS/nixpkgs' is dirty
error: builder for '/nix/store/0ip18mfdaigvc204n5x512cimvvjf75i-hwloc-1.11.9.drv' failed with exit code 1;
       last 25 log lines:
       > configure.ac:37: installing './config/config.guess'
       > configure.ac:37: installing './config/config.sub'
       > configure.ac:40: installing './config/install-sh'
       > configure.ac:40: installing './config/missing'
       > doc/examples/Makefile.am: installing './config/depcomp'
       > parallel-tests: installing './config/test-driver'
       > automake: warnings are treated as errors
       > utils/hwloc/Makefile.am:77: warning: escaping \# comment markers is not portable
       > utils/lstopo/Makefile.am:74: warning: escaping \# comment markers is not portable
       > autoreconf: error: automake failed with exit status: 1
       > libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, './config'.
       > libtoolize: copying file './config/ltmain.sh'
       > libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, './config'.
       > libtoolize: copying file './config/libtool.m4'
       > libtoolize: copying file './config/ltoptions.m4'
       > libtoolize: copying file './config/ltsugar.m4'
       > libtoolize: copying file './config/ltversion.m4'
       > libtoolize: copying file './config/lt~obsolete.m4'
       > configure.ac:49: installing './config/compile'
       > configure.ac:40: installing './config/missing'
       > doc/examples/Makefile.am: installing './config/depcomp'
       > automake: warnings are treated as errors
       > utils/hwloc/Makefile.am:77: warning: escaping \# comment markers is not portable
       > utils/lstopo/Makefile.am:74: warning: escaping \# comment markers is not portable
       > autoreconf: error: automake failed with exit status: 1
       For full logs, run:
         nix log /nix/store/0ip18mfdaigvc204n5x512cimvvjf75i-hwloc-1.11.9.drv
```

> The dependency was from libtbbbind, which as I understand, is used here in a precompiled binary.

In anycase, it seems like there is work in progress to update tbb:

- https://github.com/Slicer/Slicer/pull/8506
