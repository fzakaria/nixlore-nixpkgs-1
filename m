From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskore: fixed broken package (doJailbreak, dontCheck)
Date: Wed, 25 Jun 2025 13:31:32 +0000
Message-ID: <419877.rc2166730562@nixpkgs.nixlore.dev>
In-Reply-To: <419877.r2958167182@nixpkgs.nixlore.dev>
References: <419877@nixpkgs.nixlore.dev> <419877.r2958167182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419877#discussion_r2166730562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1795,4 +1795,7 @@ builtins.intersectAttrs super {
>  
>    # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
>    cpython = doJailbreak super.cpython;
> +
> +  # Upper bounds of transformers and bytestring too strict; tests fail
> +  haskore = dontCheck (doJailbreak super.haskore);

Also, any chance to fix the tests? What kind of failure are we getting?
