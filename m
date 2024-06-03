From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 03 Jun 2024 17:35:59 +0000
Message-ID: <294504.c2145769799@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2145769799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to add another patch
> [...]
> We will have to wait for #307880

Proved myself wrong on both accounts.

Now that I understand a bit more about LTO on Darwin, I went back to @szlend's [suggestion to use `-fuse-ld=lld`](https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2121832111). This means on macOS we have to use `llvmPackages.stdenv` to build even without JIT - but we get LTO even before the other PR. We could go back to non-LLVM once the other PR is merged.

I was able to minimize the patch to a small makefile change for darwin up to v15 and just a configure flag for 16+. I also brought this up for [discussion upstream](https://postgr.es/m/flat/427c7c25-e8e1-4fc5-a1fb-01ceff185e5b%40technowledgy.de).

I confirmed aarch64-darwin building fine on **this** branch:
- `postgresql_12`, `postgresql_13`, `postgresql_14`, `postgresql_15`, `postgresql_16`
- `postgresql_12_jit`, `postgresql_13_jit`, `postgresql_14_jit`, `postgresql_15_jit`, `postgresql_16_jit`

So, this PR is not blocked anymore and should be ready to go from my side.
