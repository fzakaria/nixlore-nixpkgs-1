From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Fri, 17 May 2024 21:19:22 +0000
Message-ID: <311777.rc1605556251@nixpkgs.nixlore.dev>
In-Reply-To: <311777.rc1600807105@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.rc1600807105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1605556251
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

Oh I didn't see that, haha. But why is it the case? The code looks pretty innocent.
