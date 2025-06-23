From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.lib.combineInputs: init
Date: Mon, 23 Jun 2025 10:46:19 +0000
Message-ID: <416246.rc2161298419@nixpkgs.nixlore.dev>
In-Reply-To: <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
References: <416246@nixpkgs.nixlore.dev> <416246.patch.223c85919f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416246#discussion_r2161298419
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -730,4 +730,148 @@ rec {
> [...]
> +      # Example:
> +      #
> +      #   isNotSelected common [ frontend backend common ]
> +      #   => false
> +      #
> +      #   isNotSelected lens [ frontend backend common ]
> +      #   => true
> +      isNotSelected = input: pkgs.lib.all (p: input.outPath or null != p.outPath) packages;

I think lib is in scope.
```suggestion
      isNotSelected = input: lib.all (p: input.outPath or null != p.outPath) packages;
```
