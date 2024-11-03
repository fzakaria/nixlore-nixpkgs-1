From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Sun, 03 Nov 2024 09:15:00 +0000
Message-ID: <353197.c2453338631@nixpkgs.nixlore.dev>
In-Reply-To: <353197@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#issuecomment-2453338631
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My motivation for looking at this is that I have some 3rd-party programs which rely on the output of `magick -list configure`, as far as I know, they're not relying on the paths.

I haven't come across derivations with multiple outputs before, but I assume your concern is because the other outputs can be removed, e.g. garbage collected, which will of course break the reported path?

What if we remove the paths from the report?  That isn't ideal as it is missing information which is available on other platforms, but is better than the current situation where no information is included.

The output in that case would be something like:

```
$ magick -list configure

Path: /nix/store/wv41k579w2vpyf01smr1dw21k5ii0127-imagemagick-7.1.1-39/share/ImageMagick-7/configure.xml

Name                  Value
-------------------------------------------------------------------------------
CC                    gcc
CHANNEL_MASK_DEPTH    32
COPYRIGHT             Copyright (C) 1999 ImageMagick Studio LLC
CXX                   g++
CXXFLAGS              -g -O2 -pthread
DEFS                  -DHAVE_CONFIG_H
DELEGATES             bzlib cairo djvu fftw fontconfig freetype heic jng jp2 jpeg jxl lcms lqr lzma openexr pangocairo png raw rsvg tiff webp x xml zlib zstd
DISTCHECK_CONFIG_FLAGS 'CC=gcc' 'CXX=g++'  --disable-deprecated  --with-quantum-depth=16  --with-jemalloc=no  --with-umem=no  --with-autotrace=no  --with-dps=no  --with-flif=no  --with-fpx=no  --with-gslib=no  --with-fontpath=  --with-gs-font-dir=no  --with-uhdr=no  --with-wmf=no  --with-perl=no 
FEATURES              Channel-masks(32-bit) Cipher DPC HDRI OpenMP
GIT_REVISION          21316
HOST                  x86_64-pc-linux-gnu
LIB_VERSION           0x711
LIB_VERSION_NUMBER    7,1,1,39
NAME                  ImageMagick
PCFLAGS               -fopenmp -DMAGICKCORE_HDRI_ENABLE=1 -DMAGICKCORE_QUANTUM_DEPTH=16 -DMAGICKCORE_CHANNEL_MASK_DEPTH=32
QuantumDepth          16
RELEASE_DATE          2024-10-02
SECURITY_POLICY       open
TARGET_CPU            x86_64
TARGET_OS             linux-gnu
TARGET_VENDOR         pc
VERSION               7.1.1
WEBSITE               https://imagemagick.org

Path: [built-in]

Name                  Value
-------------------------------------------------------------------------------
DELEGATES             bzlib cairo djvu fftw fontconfig freetype heic jng jp2 jpeg jxl lcms lqr lzma openexr pangocairo png raw rsvg tiff webp x xml zlib zstd
FEATURES              Cipher DPC HDRI OpenMP(4.5) 
MAGICK_TEMPORARY_PATH /tmp
NAME                  ImageMagick
QuantumDepth          Q16
```
