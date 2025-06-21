From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sat, 21 Jun 2025 12:04:12 +0000
Message-ID: <418719.rc2160019087@nixpkgs.nixlore.dev>
In-Reply-To: <418719.patch.4578b4e63e32@nixpkgs.nixlore.dev>
References: <418719@nixpkgs.nixlore.dev> <418719.patch.4578b4e63e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418719#discussion_r2160019087
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2528,6 +2528,27 @@ with haskellLib;
> [...]
> +      version = "0.11.1";
> +      src = pkgs.fetchFromGitHub {
> +        owner = "solatis";
> +        repo = "haskell-hexstring";
> +        rev = "7b078c902a95026b3595fbe4749438993626dd77";
> +        hash = "sha256-wCFfsQfJ5cPWHQ3Bt/HIsvAppQKxWyiomqpHBvs6/uc=";
> +      };
> +  } super.hexstring);

Better solution for the CRLF.

```suggestion
    (overrideCabal (drv: {
      prePatch = ''
        ${drv.prePatch or ""}
        ${lib.getExe' pkgs.buildPackages.dos2unix "dos2unix"} *.cabal
     '';
    }) super.hexstring);
```
