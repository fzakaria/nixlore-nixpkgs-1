From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Sat, 18 May 2024 09:42:20 +0000
Message-ID: <304352.rc1605735343@nixpkgs.nixlore.dev>
In-Reply-To: <304352.patch.9e9a2f26b4d5@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev> <304352.patch.9e9a2f26b4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#discussion_r1605735343
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -20,6 +21,11 @@ in
>  , version, revision ? null
>  , sha256 ? null
>  , src ? fetchurl { url = "mirror://hackage/${pname}-${version}.tar.gz"; inherit sha256; }
> +  # The GHC to build this package with.
> +  #
> +  # `haskell.lib.justStaticExecutables` will add this to `disallowedRequisites`
> +  # unless `needsGHCAtRuntime` is set.
> +, ghc ? originalGHC

Why are you threading it through in this way? It doesn't really make sense that you can freely pass `ghc = …` to `haskellPackages.mkDerivation` as that already has a predetermined GHC and no other would work. You can simply rely on `ghc` as it is already in scope, can't you?
