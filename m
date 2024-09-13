From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Fri, 13 Sep 2024 13:11:54 +0000
Message-ID: <336550.rc1758843543@nixpkgs.nixlore.dev>
In-Reply-To: <336550.rc1731907420@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev> <336550.rc1731907420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#discussion_r1758843543
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -399,6 +402,8 @@ stdenv.mkDerivation (rec {
>          nativeInstallFlags
>        ])
>      )
> +  ] ++ optionals enableDebuginfod [
> +    "-DLLVM_ENABLE_CURL=ON"

I modeled this according to how it's done in the rest of the file. Should I just break the convention?
