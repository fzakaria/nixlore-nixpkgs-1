From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Wed, 22 May 2024 22:00:01 +0000
Message-ID: <304352.rc1610719101@nixpkgs.nixlore.dev>
In-Reply-To: <304352.rc1605735343@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev> <304352.rc1605735343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#discussion_r1610719101
X-GitHub-Login: 9999years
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

Hmm. I guess you're right that this is usually redundant, but I see no reason why it wouldn't work. I'll remove it for now.
