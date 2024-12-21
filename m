From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9121: init at 9.12.1
Date: Sat, 21 Dec 2024 20:16:16 +0000
Message-ID: <367194.rc1894681825@nixpkgs.nixlore.dev>
In-Reply-To: <367194.rc1894681235@nixpkgs.nixlore.dev>
References: <367194@nixpkgs.nixlore.dev> <367194.rc1894681235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367194#discussion_r1894681825
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -462,6 +462,20 @@ in
> [...]
> +          bb.packages.ghc9101;
> +        inherit (buildPackages.python3Packages) sphinx;
> +        # Need to use apple's patched xattr until
> +        # https://github.com/xattr/xattr/issues/44 and
> +        # https://github.com/xattr/xattr/issues/55 are solved.
> +        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
> +        # 2023-01-15: Support range >= 11 && < 16
> +        buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_18;

Thanks, updated.
