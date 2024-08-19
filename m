From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llvmlite: make it statically link to llvm
Date: Mon, 19 Aug 2024 23:28:49 +0000
Message-ID: <335416.rc1722504915@nixpkgs.nixlore.dev>
In-Reply-To: <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
References: <335416@nixpkgs.nixlore.dev> <335416.patch.62fae879a82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335416#discussion_r1722504915
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
> @@ -28,34 +30,31 @@ buildPythonPackage rec {
> [...]
> -    ${python.executable} runtests.py
> +    python runtests.py
>      runHook postCheck
>    '';
>  
>    __impureHostDeps = lib.optionals stdenv.isDarwin [ "/usr/lib/libm.dylib" ];
>  
> -  passthru.llvm = llvm;

We should keep the passthru, since dynamic linking is still the default.
