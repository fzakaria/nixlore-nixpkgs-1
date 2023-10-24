From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.4.6 -> 9.4.7 (backport) [23.05]
Date: Tue, 24 Oct 2023 02:28:18 +0000
Message-ID: <263050.rc1369477781@nixpkgs.nixlore.dev>
In-Reply-To: <263050.patch.63c25dd26685@nixpkgs.nixlore.dev>
References: <263050@nixpkgs.nixlore.dev> <263050.patch.63c25dd26685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263050#discussion_r1369477781
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -375,7 +377,31 @@ in {
> [...]
> +      # https://github.com/xattr/xattr/issues/44 and
> +      # https://github.com/xattr/xattr/issues/55 are solved.
> +      inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
> +      # Support range >= 10 && < 14
> +      buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_12;
> +      llvmPackages = pkgs.llvmPackages_12;
> +    };
> +    ghc94 = ghc947;

We generally don't change the default GHC version when backporting versions of GHC to the stable branches, since it has the possibility of breaking Haskell packages that are currently working.

We also have no automated way to easily detect breakages on the stable branches.
