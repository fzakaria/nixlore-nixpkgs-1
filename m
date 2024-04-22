From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Mon, 22 Apr 2024 14:23:22 +0000
Message-ID: <305408.c2069640022@nixpkgs.nixlore.dev>
In-Reply-To: <305408@nixpkgs.nixlore.dev>
References: <305408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305408#issuecomment-2069640022
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ghostofannalee these sorts of mistakes are quite likely --- I don't begrudge the author. That is why @RossComputerGuy doing the deduplication is such a good thing! --- it's best to make that mistake much less likely than try to just be more vigilant than is feasible.

hmm, i think for llvm12 it might have needed to be `$out` as when i try to build `nix-build -A pkgsCross.x86_64-freebsd.libcxx` it fails with:
```
/nix/store/fv8plrk4s537n2hrnr2djhf734b3lkx8-libcxx-x86_64-unknown-freebsd13-12.0.1-dev/include/c++/v1: No such file or directory
```

`pkgsCross.x86_64-freebsd.llvmPackages_16.libcxx` works (with $dev) tho, so i think https://github.com/NixOS/nixpkgs/commit/ce789e7e35e7cf72f5424f35d1b8b3ffcedd9226 was correct in using $out for llvm12 and $dev for the rest.
