From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:36:18 +0000
Message-ID: <346043.rc1786910849@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786266265@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786266265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786910849
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -84,16 +84,21 @@ stdenv.mkDerivation ({
> [...]
> -    # which patches out the assert include causing an implicit definition of
> -    # assert. It would be nicer to understand why compiler-rt thinks it should
> -    # be able to #include <assert.h> in the first place; perhaps it's in the
> -    # wrong, or perhaps there is a way to provide an assert.h.
> -    "-Wno-error=implicit-function-declaration"
> -  ]);
> +  env = {
> +    NIX_CFLAGS_COMPILE = toString ([

Using `toString` this way is a pretty pervasive pattern for `NIX_CFLAGS_COMPILE`. That’s probably something that should be reconsidered in the future (particularly once structured attrs becomes the default).
