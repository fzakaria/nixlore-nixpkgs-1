From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: swig3 -> swig4
Date: Tue, 27 Aug 2024 19:54:34 +0000
Message-ID: <337624.r2264328315@nixpkgs.nixlore.dev>
In-Reply-To: <337624@nixpkgs.nixlore.dev>
References: <337624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337624#pullrequestreview-2264328315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully built the following on `aarch64-linux`:

```
apfel
audit
autodock-vina
babeltrace2
codec2
comedilib
cvc4
dtc
fastnlo-toolkit
freecad
gdal
gdalMinimal
gforth
gnucash
gsm
hamlib_3
highlight
kodi
kodi-gbm
kodi-wayland
libdnf
libftdi
libnl
libnvme
libratbag
libredwg
libsForQt5.libopenshot
libsbml
libselinux
libsemanage
libyafaray
llvmPackages.lldb
mapserver
mlt
mupdf
mysql-workbench
nnpdf
openmm
openturns
partio
pjsip
plfit
proot
python311Packages.pivy
python3Packages.catboost
python3Packages.faiss
python3Packages.fenics
python3Packages.hfst
python3Packages.htseq
python3Packages.ihm
python3Packages.lightgbm
python3Packages.m2crypto
python3Packages.marisa
python3Packages.marisa-trie
python3Packages.mecab-python3
python3Packages.meep
python3Packages.pc-ble-driver-py
python3Packages.py-slvs
python3Packages.pybox2d
python3Packages.pycdio
python3Packages.pygsl
python3Packages.pyscard
python3Packages.pyunbound
python3Packages.sigrok
snagboot
trexio
trilinos
trilinos-mpi
unbound
volume_key
zeek
```

I didn’t see any obvious regressions from Hydra. `python3Packages.pymupdf` fails building a MuPDF with SWIG stuff enabled, but that already happens on `master`. I also successfully built `gdal` on `aarch64-darwin`.

I think this is good to land; thank you! The next cycle will probably be in a couple of weeks. If you want to get involved in pinning anything that happens to break, [malob’s status pages](https://malob.github.io/nix-review-tools-reports/) can be useful and I’d suggest joining the [Staging room](https://matrix.to/#/#staging:nixos.org) on Matrix, but since it looks like this should be an uneventful bump I’m sure we can handle it with our existing resources.

Given the complete lack of regressions here so far, it seems like removing `swig3` is in sight, if we can do something about old LLDBs and Gforth. I think dropping support for old versions of LLDB should be okay, as it’s not part of the core LLVM compiler toolchains and it should presumably be reasonably backwards‐compatible. No idea about Gforth, but since it uses a fork anyway, if it becomes the last remaining user we could probably just move the `swig3` derivation into its directory…

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
