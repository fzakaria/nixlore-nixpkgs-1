From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:49:01 +0000
Message-ID: <383165.rc2252036671@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2250041777@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2250041777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2252036671
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -335,7 +335,9 @@ let
>    inherit (stdenv) buildPlatform hostPlatform targetPlatform;
>  
>    # TODO(@Ericson2314) Make unconditional
> -  targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
> +  targetPrefix = lib.optionalString (
> +    !hostPlatform.canExecute targetPlatform

I tried forcing `targetPrefix` for all compilers, native, native cross or fully cross, earlier, but that comes with a lot more challenges down the road, so I reverted these parts again.
