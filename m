From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {itk_5_2, python312Packages.itk}: unbreak by disabling RTK cmake module
Date: Wed, 01 Jan 2025 18:11:06 +0000
Message-ID: <366994.c2567099173@nixpkgs.nixlore.dev>
In-Reply-To: <366994@nixpkgs.nixlore.dev>
References: <366994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366994#issuecomment-2567099173
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely the `python31xPackages.itk` builds were broken by the GCC 14 bump:

```
[  9%] Building C object Modules/ThirdParty/VNL/src/vxl/v3p/netlib/CMakeFiles/itkv3p_netlib.dir/lapack/complex16/zgges.c.o
In file included from /build/source/build/Wrapping/castxml_inputs/itkPyImageFilter.cxx:2:
In file included from /build/source/Modules/Core/Common/include/itkOffset.h:22:
In file included from /build/source/Modules/Core/Common/include/itkMath.h:32:
In file included from /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/cmath:3906:
In file included from /nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/bits/specfun.h:44:
/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116/include/c++/14-20241116/limits:1989:1: error: invalid suffix 'F32' on floating constant
 1989 | __glibcxx_float_n(32)
```

Not sure if it would make sense to go the direction of tensorflow in partially overriding `stdenv`:

```
    stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
```
