From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9102: init at 9.10.2
Date: Mon, 05 May 2025 20:28:51 +0000
Message-ID: <403999.rc2074142250@nixpkgs.nixlore.dev>
In-Reply-To: <403999.rc2073415478@nixpkgs.nixlore.dev>
References: <403999@nixpkgs.nixlore.dev> <403999.rc2073415478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403999#discussion_r2074142250
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -391,11 +391,36 @@ in
> [...]
> +        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
> +        llvmPackages = pkgs.llvmPackages_15;
> +      };
>        ghc910 = compiler.ghc9101;
>        ghc9121 = callPackage ../development/compilers/ghc/9.12.1.nix {
>          bootPkgs =
>            # No suitable bindist packaged yet
> -          bb.packages.ghc9101;

Not sure how many rebuilds, but some we could avoid for now. We could bump this together with making 9.10 default to 9.10.2 in haskell-updates.

(essentially the same thing that you're saying @maralorn)
