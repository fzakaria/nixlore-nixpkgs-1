From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Thu, 16 May 2024 20:21:07 +0000
Message-ID: <311777.rc1603983400@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600786990@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600786990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1603983400
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -13,7 +13,7 @@
>  , python3
>  , fixDarwinDylibNames
>  , version
> -, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
> +, cxxabi ? null

It seems like boost started working with libcxxabi when cross compiling to FreeBSD with the LLVM 12 -> 16 update, so maybe it was just a bug in libcxxabi all along that got fixed?  I'm fine with unconditionally using libcxxabi, as long as we bear in mind that we might find reasons in the future that we need to match what normal FreeBSD does and switch back to libcxxrt.
