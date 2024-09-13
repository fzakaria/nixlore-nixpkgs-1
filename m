From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Fri, 13 Sep 2024 13:17:54 +0000
Message-ID: <336550.rc1758856441@nixpkgs.nixlore.dev>
In-Reply-To: <336550.rc1731907163@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev> <336550.rc1731907163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#discussion_r1758856441
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -399,6 +402,8 @@ stdenv.mkDerivation (rec {
>          nativeInstallFlags
>        ])
>      )
> +  ] ++ optionals enableDebuginfod [

`optionals` is often preferred regardless, because `optional` can produce very confusing results if you accidentally give it a list.
