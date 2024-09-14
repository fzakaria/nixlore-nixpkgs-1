From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: 1.24.8 -> 1.24.9
Date: Sat, 14 Sep 2024 15:32:07 +0000
Message-ID: <338680.c2351033496@nixpkgs.nixlore.dev>
In-Reply-To: <338680@nixpkgs.nixlore.dev>
References: <338680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338680#issuecomment-2351033496
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the darwin failure in case it helps

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/yds0i2kafj6dmvhpg275wwwhymfgqq8b-mupdf-1.24.8-source.tar.gz
source root is mupdf-1.24.8-source
setting SOURCE_DATE_EPOCH to timestamp 1721817351 of file mupdf-1.24.8-source/thirdparty/tesseract.txt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/nvmjz5f7hfilyx8p98g00ialvsp23y43-0002-Add-Darwin-deps.patch
patching file Makerules
Hunk #1 succeeded at 208 with fuzz 1 (offset 55 lines).
applying patch /nix/store/dw4z9fs6kl2fgm0fv6aqjnci09jg6kjl-0003-Fix-cpp-build.patch
patching file scripts/wrap/cpp.py
Hunk #1 succeeded at 5055 (offset 460 lines).
substituteStream() in derivation mupdf-1.24.8: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makerules')
patching script interpreter paths in scripts/mupdfwrap.py
scripts/mupdfwrap.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/ks8acr22s4iggnmvxydm5czl30racy32-python3-3.12.5/bin/python3"
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./thirdparty/lcms2/ltmain.sh
./thirdparty/lcms2/configure
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/gyp8mby6x8fljfm8f942w2mkyjdjk6pc-bash-5.2p32/bin/bash prefix=\$\(out\) shared=yes USE_SYSTEM_LIBS=yes PKG_CONFIG=/nix/store/8y616797pbbagd1405prc1lwgc5p4r0y-pkg-config-wrapper-0.29.2/bin/pkg-config HAVE_X11=no USE_TESSERACT=yes
Makethird:57: *** missing separator.  Stop.

coming from mupdf @fpletz
