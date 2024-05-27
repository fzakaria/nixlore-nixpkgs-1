From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Mon, 27 May 2024 17:41:13 +0000
Message-ID: <311777.rc1616291798@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600807105@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600807105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1616291798
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -381,6 +393,8 @@ stdenv.mkDerivation (rec {
>          nativeInstallFlags
>        ])
>      )
> +  ] ++ optionals (!enableTerminfo) [
> +    "-DLLVM_ENABLE_TERMINFO=OFF"

@alyssais Good point. But I guess it's still nice to quickly test that cross still works etc. too so that can help.
