From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Thu, 16 Jan 2025 20:02:34 +0000
Message-ID: <369527.c2596788031@nixpkgs.nixlore.dev>
In-Reply-To: <369527@nixpkgs.nixlore.dev>
References: <369527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369527#issuecomment-2596788031
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but they turn off the error though...
> 
> [nixpkgs/pkgs/development/compilers/tinycc/default.nix](https://github.com/NixOS/nixpkgs/blob/88195a94f390381c6afcdaa933c2f6ff93959cb4/pkgs/development/compilers/tinycc/default.nix#L93-L98)
> 
> Lines 93 to 98 in [88195a9](/NixOS/nixpkgs/commit/88195a94f390381c6afcdaa933c2f6ff93959cb4)
>  env.NIX_CFLAGS_COMPILE = toString ( 
>    lib.optionals stdenv.cc.isClang [ 
>      "-Wno-error=implicit-int" 
>      "-Wno-error=int-conversion" 
>    ] 
>  ); 
> 
> is there any way to change what compiler is used for the tests?

The errors are only removed when the stdenv c compiler is clang. When gcc is used, the default for nixpkgs builds and what is used for tinycc, those errors are not removed.

I've tested building tinycc with those to flags being passed unconditionally on x86_64-linux and it worked. However, I do not know if there's any other reason for them to be only passed when the c compiler is clang.
