From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.4.6 -> 9.4.7 (backport) [23.05]
Date: Tue, 24 Oct 2023 02:34:14 +0000
Message-ID: <263050.rc1369480377@nixpkgs.nixlore.dev>
In-Reply-To: <263050.rc1369477781@nixpkgs.nixlore.dev>
References: <263050@nixpkgs.nixlore.dev> <263050.rc1369477781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263050#discussion_r1369480377
X-GitHub-Login: thomasjm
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

Oh right -- just fixed both occurrences to be `ghc945` again.
