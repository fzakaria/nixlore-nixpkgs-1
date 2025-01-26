From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 26 Jan 2025 09:55:27 +0000
Message-ID: <354755.rc1929708057@nixpkgs.nixlore.dev>
In-Reply-To: <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev> <354755.patch.09519744f1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#discussion_r1929708057
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -10,50 +12,83 @@
>    enableLibcxx ? false,
>  }:
>  
> -stdenv.mkDerivation {
> -  unwrapped = clang-unwrapped;
> +let
> +  clang-tools = stdenv.mkDerivation (finalAttrs: {

This let shouldn't be necessary any more — that's the point of finalAttrs.
