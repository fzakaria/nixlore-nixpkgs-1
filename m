From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 05:35:46 +0000
Message-ID: <263082.rc1371176254@nixpkgs.nixlore.dev>
In-Reply-To: <263082.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.patch.8891c0a74a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1371176254
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -1,3 +1,42 @@
> [...]
> +          "setuptools-check-hook"
> +          "unittest-check-hook"
> +
> +          # shame on you, llvm!
> +          "llvm"
> +          "compiler-rt"
> +          "libcxx"
> +          "libcxxabi"

the llvm sets use the normal `makeScope` and that's why there's no `__spliced`'s  in the sets own `callPackage`

I'm little by little working on making the sets better https://github.com/NixOS/nixpkgs/issues/253671
once I dedupe more stuff it'll be much easier to dedupe and improve the `llvm/*/default.nix`'es

Nice list name.
