From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: no dynamic way without enableShared
Date: Mon, 26 Feb 2024 11:09:29 +0000
Message-ID: <288103.rc1502433255@nixpkgs.nixlore.dev>
In-Reply-To: <288103.patch.f4f56c7af274@nixpkgs.nixlore.dev>
References: <288103@nixpkgs.nixlore.dev> <288103.patch.f4f56c7af274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288103#discussion_r1502433255
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -99,11 +99,14 @@ let
> [...]
> +    GhcLibWays += p
> +  '' + lib.optionalString enableShared ''
> +    GhcLibWays += dyn
>    '' + lib.optionalString (targetPlatform != hostPlatform) ''
>      Stage1Only = ${if targetPlatform.system == hostPlatform.system then "NO" else "YES"}
>      CrossCompilePrefix = ${targetPrefix}
> -  '' + lib.optionalString (!enableProfiledLibs) ''
> -    GhcLibWays = "v dyn"

Can you explain why you are using `v` unconditionally and adding `p` which apparently wasn’t present before?
