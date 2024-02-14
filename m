From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avogadro2: 1.98.1 -> 1.99.0
Date: Wed, 14 Feb 2024 09:38:56 +0000
Message-ID: <288514.c1943393370@nixpkgs.nixlore.dev>
In-Reply-To: <288514@nixpkgs.nixlore.dev>
References: <288514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288514#issuecomment-1943393370
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only two: 

  * `python3.pkgs.openbabel-bindings` which is easy to fix. The only complaint is that `unstable-xxx` is not a valid PEP 440 version string. I'm pretending to be a beta version now.
  * `molsketch` which fails with exactly one C++ error, which I assume _could_ be easy to fix:
```
[ 96%] Building CXX object molsketch/CMakeFiles/molsketch.dir/qrc_licenses.cpp.o
In file included from /build/Molsketch-0.8.0/obabeliface/obabeliface.cpp:53:
/build/Molsketch-0.8.0/obabeliface/obabeliface.cpp: In function 'bool Molsketch::hasCoordinates(OpenBabel::OBMol&)':
/nix/store/ncamfpizybnjqby2xyb97cc9v36hvvqx-openbabel-unstable-06-12-23/include/openbabel3/openbabel/obiter.h:417:49: error: 'impl' has not been declared
  417 | #define FOR_ATOMS_OF_MOL(a,m)     for (auto a : impl::MolGetAtoms(m))
```
