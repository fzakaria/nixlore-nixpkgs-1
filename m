From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 14 May 2025 08:06:45 +0000
Message-ID: <401753.rc2088333107@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072460143@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072460143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2088333107
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-math";
> +    tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-E7u3EtpqNLvcqI5ycezwwAlbVHM3JdqeyLFWYlEaOYo=";
> +  };
> +

this produces the following:
```sh
warning: Git tree '/home/ulysses/projects/nix/nixpkgs' is dirty
this derivation will be built:
  /nix/store/v83vqnp10dxwlgx9z4km77zgdvnj5mlg-gz-math-8.2.0.drv
building '/nix/store/v83vqnp10dxwlgx9z4km77zgdvnj5mlg-gz-math-8.2.0.drv'...
error: builder for '/nix/store/v83vqnp10dxwlgx9z4km77zgdvnj5mlg-gz-math-8.2.0.drv' failed with exit code 2;
       last 25 log lines:
       >    18 | #include <gtest/gtest.h>
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[1]: *** [CMakeFiles/Makefile2:1726: src/CMakeFiles/UNIT_AxisAlignedBox_TEST.dir/all] Error 2
       > make[2]: *** [src/CMakeFiles/UNIT_Box_TEST.dir/build.make:79: src/CMakeFiles/UNIT_Box_TEST.dir/Box_TEST.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1758: src/CMakeFiles/UNIT_Box_TEST.dir/all] Error 2
       > make[2]: *** [src/CMakeFiles/UNIT_Cone_TEST.dir/build.make:79: src/CMakeFiles/UNIT_Cone_TEST.dir/Cone_TEST.cc.o] Error 1
       > make[2]: *** [src/CMakeFiles/UNIT_Color_TEST.dir/build.make:79: src/CMakeFiles/UNIT_Color_TEST.dir/Color_TEST.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1854: src/CMakeFiles/UNIT_Cone_TEST.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:1822: src/CMakeFiles/UNIT_Color_TEST.dir/all] Error 2
       > make[2]: *** [src/CMakeFiles/UNIT_Angle_TEST.dir/build.make:79: src/CMakeFiles/UNIT_Angle_TEST.dir/Angle_TEST.cc.o] Error 1
       > /build/source/src/Capsule_TEST.cc:17:10: fatal error: gtest/gtest.h: No such file or directory
       >    17 | #include <gtest/gtest.h>
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[1]: *** [CMakeFiles/Makefile2:1662: src/CMakeFiles/UNIT_Angle_TEST.dir/all] Error 2
       > make[2]: *** [src/CMakeFiles/UNIT_Capsule_TEST.dir/build.make:79: src/CMakeFiles/UNIT_Capsule_TEST.dir/Capsule_TEST.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1790: src/CMakeFiles/UNIT_Capsule_TEST.dir/all] Error 2
       > /build/source/src/AxisAlignedBoxHelpers_TEST.cc:17:10: fatal error: gtest/gtest.h: No such file or directory
       >    17 | #include <gtest/gtest.h>
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[2]: *** [src/CMakeFiles/UNIT_AxisAlignedBoxHelpers_TEST.dir/build.make:79: src/CMakeFiles/UNIT_AxisAlignedBoxHelpers_TEST.dir/AxisAlignedBoxHelpers_TEST.cc.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1694: src/CMakeFiles/UNIT_AxisAlignedBoxHelpers_TEST.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
       For full logs, run:
         nix log /nix/store/v83vqnp10dxwlgx9z4km77zgdvnj5mlg-gz-math-8.2.0.drv
```
