From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc865Binary: drop unevaluatable packages
Date: Tue, 02 Jan 2024 17:14:40 +0000
Message-ID: <278074.rc1439651678@nixpkgs.nixlore.dev>
In-Reply-To: <278074.rc1439287801@nixpkgs.nixlore.dev>
References: <278074@nixpkgs.nixlore.dev> <278074.rc1439287801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278074#discussion_r1439651678
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
> @@ -91,7 +95,7 @@ self: super: {
>    ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser super.ghc-lib-parser-ex;
>  
>    # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
> -  exceptions = super.exceptions_0_10_4;
> +  exceptions = null;

Good point! Let's restore it for consistency. Used `0.10.7` in proposed https://github.com/NixOS/nixpkgs/pull/278310
