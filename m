From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: swig3 -> swig4
Date: Tue, 27 Aug 2024 05:59:38 +0000
Message-ID: <337624.c2311636833@nixpkgs.nixlore.dev>
In-Reply-To: <337624@nixpkgs.nixlore.dev>
References: <337624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337624#issuecomment-2311636833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this onto `master` locally and came up with this rough, likely partially‐incorrect list of most of the direct dependencies of `swig` with a naive grep and trimming stuff that was wrong or wouldn’t build on `aarch64-linux`:

```
[emily@aarch64:~/nixpkgs]$ NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nix-output-monitor -- build --keep-going -f . apfel audit autodock-vina codec2 comedilib cvc4 dtc fastnlo-toolkit gdal gdalMinimal gforth gnucash gsm hamlib_3 highlight kodi kodi-gbm kodi-wayland libdnf libftdi libnl libnvme libratbag libredwg libselinux libsemanage libyafaray mapserver mlt mupdf mypaint mysql-workbench nnpdf openmm partio pjsip plfit proot python3Packages.catboost python3Packages.faiss python3Packages.fenics python3Packages.hfst python3Packages.htseq python3Packages.ifcopenshell python3Packages.ihm python3Packages.lightgbm python3Packages.m2crypto python3Packages.marisa python3Packages.marisa-trie python3Packages.mecab-python3 python3Packages.meep python3Packages.pc-ble-driver-py python3Packages.pivy python3Packages.py-slvs python3Packages.pybox2d python3Packages.pycdio python3Packages.pygsl python3Packages.pymupdf python3Packages.pyscard python3Packages.pyunbound python3Packages.sigrok shogun snagboot trilinos trilinos-mpi volume_key zeek babeltrace2 freecad libsbml openturns trexio unbound llvmPackages.lldb swift libsForQt5.libopenshot --impure --show-trace
```

It’s ~1,000 builds, which is not too bad. Let’s see how it goes overnight.
