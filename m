From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Thu, 01 Feb 2024 16:38:02 +0000
Message-ID: <284477.rc1474763346@nixpkgs.nixlore.dev>
In-Reply-To: <284477.patch.f17cc978f530@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev> <284477.patch.f17cc978f530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#discussion_r1474763346
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -433,24 +427,21 @@ stdenv.mkDerivation ({
> [...]
> +    configureFlags+=" --extra-include-dirs=$p/include"
> +  fi
> +  if [ -d "$p/lib" ]; then
> +    configureFlags+=" --extra-lib-dirs=$p/lib"
> +  fi
> +if [[ -d "$p/Library/Frameworks" ]]; then
> +  configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
> +fi

I don't quite understand this part in the first commit. The diff clearly tells me that I **removed** whitespace at the beginning of each line now - but `nix-diff` tells me that this makes the derivations equal now.
