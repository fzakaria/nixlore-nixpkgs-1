From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hvm3: init at 0.1.0.0-unstable-2025-03-18
Date: Wed, 19 Mar 2025 07:12:49 +0000
Message-ID: <375700.rc2002591080@nixpkgs.nixlore.dev>
In-Reply-To: <375700.patch.28042bba5e30@nixpkgs.nixlore.dev>
References: <375700@nixpkgs.nixlore.dev> <375700.patch.28042bba5e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375700#discussion_r2002591080
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hv/hvm3/package.nix b/pkgs/by-name/hv/hvm3/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  inherit (haskell.lib.compose) overrideCabal justStaticExecutables;
> +
> +  # See HVM3.cabal. GHC2024 >= ghc910.
> +  ghcVersion = "ghc910";
> +  haskellPackages = haskell.packages.${ghcVersion};
> +
> +  overrides = rec {

```suggestion
  overrides = {
```
