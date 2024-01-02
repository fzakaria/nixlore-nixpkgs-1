From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc865Binary: drop unevaluatable packages
Date: Tue, 02 Jan 2024 09:46:30 +0000
Message-ID: <278074.rc1439287801@nixpkgs.nixlore.dev>
In-Reply-To: <278074.patch.c8b5413fa683@nixpkgs.nixlore.dev>
References: <278074@nixpkgs.nixlore.dev> <278074.patch.c8b5413fa683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278074#discussion_r1439287801
X-GitHub-Login: sternenseemann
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

We could still build a version of exceptions, but I suppose it hardly matters here.
