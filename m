From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Mon, 08 Apr 2024 22:18:27 +0000
Message-ID: <301180.c2043734826@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2043734826
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @samuela looks like I wasn't thorough enough: this change broke compilation of NCCL (and I suspect other downstream consumers which access components unqualified): https://gist.github.com/ConnorBaker/deda25fd1c2b89e76770a7f3a2eceb41

I don't fully understand what's happening here.

Luckily, there aren't that many occurrences across Nixpkgs:

```console
[connorbaker@nixos-desktop:~/Packages/nixpkgs]$ rg "outputSpecified"
lib/customisation.nix
350:            outputSpecified = true;

lib/tests/misc.nix
329:      { dev.outPath = "/dev"; outPath = "/default"; outputSpecified = true; }

lib/attrsets.nix
1763:    if ! pkg ? outputSpecified || ! pkg.outputSpecified

pkgs/build-support/buildenv/default.nix
64:        (if (! drv ? outputSpecified || ! drv.outputSpecified)

pkgs/development/compilers/llvm/15/default.nix
94:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/18/default.nix
90:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/12/default.nix
65:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/16/default.nix
95:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/git/default.nix
95:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/13/default.nix
91:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/14/default.nix
88:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/compilers/llvm/9/default.nix
62:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*
70:    llvm-polly = tools.libllvm-polly.lib // { outputSpecified = false; };

pkgs/development/compilers/llvm/17/default.nix
90:    # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*

pkgs/development/cuda-modules/generic-builders/manifest.nix
324:  # anything of the sort. To remedy this, we set outputSpecified to true, and use
327:  outputSpecified = true;
347:    # causes Nix to prefer that output over the others if outputSpecified isn't set).

pkgs/tools/typesetting/tex/texlive/default.nix
119:  toTLPkgList = drv: if drv.outputSpecified or false
135:      // { outputSpecified = true; tlOutputName = tlTypeToOut.${p.tlType}; };
140:    builtins.removeAttrs mainDrv [ "outputSpecified" ];

pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
82:    outputSpecified = true;
204:builtins.removeAttrs mainDrv [ "outputSpecified" ]

pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
49:  isOldPkgList = p: ! p.outputSpecified or false && p ? pkgs && builtins.all (p: p ? tlType) p.pkgs;
62:          (p: p.outputSpecified or false -> builtins.elem (p.tlOutputName or p.outputName) [ "out" "tex" "tlpkg" ])
78:    specified = builtins.partition (p: p.outputSpecified or false) all;
118:    formatPkgs = lib.filter (p: p ? formats && (p.outputSpecified or false -> p.tlOutputName or p.outputName == "tex") && builtins.any (f: f.enabled or true) p.formats) all;
183:          (p: p.pname + (lib.optionalString (p.outputSpecified or false) " (${p.tlOutputName or p.outputName})"))

pkgs/tools/typesetting/tex/texlive/combine-wrapper.nix
32:  toSpecified = { tlType, ... }@drv: drv // { outputSpecified = true; tlOutputName = tlTypeToOut.${tlType}; };
```

My gut tells me it's got to be one of these:

- `lib/customisation.nix`: definition of `extendDerivation`
- `lib/attrsets.nix`: definition of `getOutput` and friends
- `pkgs/build-support/buildenv/default.nix`: only other sensible reference to that variable
