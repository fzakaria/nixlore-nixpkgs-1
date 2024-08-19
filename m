From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: make it statically link to llvm
Date: Mon, 19 Aug 2024 23:29:18 +0000
Message-ID: <335416.rc1722505232@nixpkgs.nixlore.dev>
In-Reply-To: <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
References: <335416@nixpkgs.nixlore.dev> <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335416#discussion_r1722505232
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
> @@ -28,34 +30,31 @@ buildPythonPackage rec {
> [...]
> -  postPatch = ''
> -    substituteInPlace ffi/Makefile.linux --replace "-static-libstdc++" ""
> +  buildInputs =
> +    [ llvm ]
> +    ++ lib.optionals withStaticLLVM [
> +      zlib
> +      libxml2.dev
> +      ncurses

`ncurses` and `zlib` are already propagated by `llvm`
