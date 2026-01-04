From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 04 Jan 2026 14:42:36 +0000
Message-ID: <354755.rc2659712897@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r2659712897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,11 +10,11 @@
>    enableLibcxx ? false,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    unwrapped = clang-unwrapped;

> In the 1st commit, I'd also remove the usage of ${finalAttrs.unwrapped} and the unwrapped argument to mkDerivation, in favor of simply ${clang-unwrapped} - it will be easier to figure out how to override it by looking at the expression.

> Eventually I've decided to leave the `finalAttrs` pattern as [suggested previously](https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1928353718) - seems that most packages use it; other than that I've split the changes into separate commits.

I too think that using `finalAttrs` either way is a good practice. However I think the `unwrapped` argument to `mkDerivation` is useless and I'd recommend to use `${clang-unwrapped}` from the file arguments directly.
