From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: make it statically link to llvm
Date: Fri, 06 Sep 2024 19:47:58 +0000
Message-ID: <335416.rc1747640073@nixpkgs.nixlore.dev>
In-Reply-To: <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
References: <335416@nixpkgs.nixlore.dev> <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335416#discussion_r1747640073
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
> @@ -28,32 +30,27 @@ buildPythonPackage rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace llvmlite/tests/test_binding.py \
> -      --replace-fail "test_linux" "nope"
> +  buildInputs = [ llvm ] ++ lib.optionals withStaticLLVM [ libxml2.dev ];
> +
> +  postPatch = lib.optionalString withStaticLLVM ''
> +    substituteInPlace ffi/build.py --replace "--system-libs --libs all" "--system-libs --libs --link-static all"

```suggestion
    substituteInPlace ffi/build.py --replace-fail "--system-libs --libs all" "--system-libs --libs --link-static all"
```
