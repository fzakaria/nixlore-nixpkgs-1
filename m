From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: add support for native FreeBSD
Date: Wed, 15 May 2024 00:29:52 +0000
Message-ID: <311777.rc1600807105@nixpkgs.nixlore.dev>
In-Reply-To: <311777.patch.3095f2de2e79@nixpkgs.nixlore.dev>
References: <311777@nixpkgs.nixlore.dev> <311777.patch.3095f2de2e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311777#discussion_r1600807105
X-GitHub-Login: rrbutani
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

~~Not opposed to this, just curious: what required this?~~

EDIT: sorry, missed your comment about bootstrap (though I don't see this option used in #296581...)

Do we want to also gate the `ncurses` dep on this option? It's currently disabled only for cross:
https://github.com/NixOS/nixpkgs/blob/e58c6b2579f01721118025823a14379c87e00eda/pkgs/development/compilers/llvm/common/llvm/default.nix#L121
