From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sat, 25 Jan 2025 15:42:57 +0000
Message-ID: <354755.rc1929565401@nixpkgs.nixlore.dev>
In-Reply-To: <354755.rc1928353718@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.rc1928353718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1929565401
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,50 +13,90 @@
>    enableLibcxx ? false,
>  }:
>  
> -stdenv.mkDerivation {
> -  unwrapped = clang-unwrapped;
> +let
> +  clang-tools = stdenv.mkDerivation {

> Might be better to use finalAttrs.finalPackage than this binding, so that it still does the right thing if overridden?

Yes, it'd also apply correctly with overlays. The current way isn't overlay friendly.
