From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Thu, 01 Feb 2024 21:27:12 +0000
Message-ID: <284477.rc1475173126@nixpkgs.nixlore.dev>
In-Reply-To: <284477.rc1474763346@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev> <284477.rc1474763346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#discussion_r1475173126
X-GitHub-Login: maralorn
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

I assume that happened because of the common whitespace prefix elimination and you likely indented the last part which you added to this string too little. If you indent this complete string uniformly this should work.
