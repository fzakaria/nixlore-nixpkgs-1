From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 17:19:08 +0000
Message-ID: <383165.rc2252146008@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2250041879@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2250041879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2252146008
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -474,7 +476,7 @@ in
>  
>  stdenv.mkDerivation (
>    {
> -    pname = "${targetPrefix}ghc${variantSuffix}";
> +    pname = "${targetPlatform.config}-ghc${variantSuffix}";

I can keep the old condition here, too, no problem.
