From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.lib.combineInputs: init
Date: Mon, 23 Jun 2025 10:50:57 +0000
Message-ID: <416246.rc2161311723@nixpkgs.nixlore.dev>
In-Reply-To: <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
References: <416246@nixpkgs.nixlore.dev> <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416246#discussion_r2161311723
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -505,88 +505,10 @@ package-set { inherit pkgs lib callPackage; } self
> [...]
> -      # that we need to be careful to remove dependencies that are in the
> -      # `selected` packages.
> -      #
> -      # For instance, in the above example, if `common` is a dependency of
> -      # `backend`, then zipperCombinedPkgs needs to be careful to filter out
> -      # `common`, because cabal will end up ignoring that built version,
> -      # assuming new-style commands.
> -      zipperCombinedPkgs = vals: pkgs.lib.concatMap (drvList: pkgs.lib.filter isNotSelected drvList) vals;

This function name seems weird to me. :laughing:
