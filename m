From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Wed, 28 Feb 2024 12:13:48 +0000
Message-ID: <292043.rc1505853794@nixpkgs.nixlore.dev>
In-Reply-To: <292043.patch.395f498255fc@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.patch.395f498255fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1505853794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -1,75 +1,112 @@
> [...]
> -# https://reviews.llvm.org/rG1687f2bbe2e2aaa092f942d4a97d41fad43eedfb
> -, headersOnly ? false
>  }:
>  
>  let
>    basename = "libcxx";
> -in
> +  cxxabi = if stdenv.hostPlatform.isFreeBSD then libcxxrt else null;

This removes the ability to choose the other runtime.  I don't think that's a common need but maybe it was still nice to have the option?
