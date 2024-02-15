From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Thu, 15 Feb 2024 17:20:25 +0000
Message-ID: <276846.c1946657946@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-1946657946
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TLDR**: I would like to try to add a `rocblasWithTensile` package that is built on top of `rocblas`(without tensile), and consumers who don't need it should pick the one without.

I don't know which other consumers besides MIOpen need/benefit from tensile.

Looking at https://github.com/ROCm/rocBLAS/blob/adb8567f1bdad56b3b688a0b6dec1f79bf438ab4/CMakeLists.txt
i wonder if it is possible with a few changes to split the build into derivations like this
1. `rocblas`: first build `rocblas` without `buildTensile`
2. `gfx[...device..]`: put together a nice working directory to build ONLY the tensile parts per gpuTarget with only `$path/lib/rocblas/library` as the output
3. `rocblasWithTensile`: create rocblas with Tensile by symlinking from 1 and 2 as required

Consumers who don´t need tensile could get that as `rocblasWithTensile.override { buildTensile = false; }`, even from the cache. That flag already exists. We could decide if we also want to expose it as a package and use that in most downstream consumers. For changes to gpuTargets, caching should also work with this setup. Provided the grouping by GPU arch is not too important.
