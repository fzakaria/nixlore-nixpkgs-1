From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.*: Add devExtraCmakeFlags parameter
Date: Sun, 15 Sep 2024 15:56:59 +0000
Message-ID: <342040.c2351651793@nixpkgs.nixlore.dev>
In-Reply-To: <342040@nixpkgs.nixlore.dev>
References: <342040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342040#issuecomment-2351651793
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you share an example use case? What flags did you want to set?

Setting LLVM_BUILD_INSTRUMENTED=IR, LLVM_PROFDATA, LLVM_USE_LTO in various cases in order to get a PGO/LTO build is one.

More generally, as a dev, I want to test LLVM in a variety of different configurations using options documented at https://llvm.org/docs/CMake.html.

Some options may (or may not, I don't know if nixpkgs has a policy on this) deserve being parameters in their own right (like for example the PGO/LTO build maybe), but in general it is useful to be able to access arbitrary cmake parameters consistently across the whole of LLVM for the sake of development and testing.
