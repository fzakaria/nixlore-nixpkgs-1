From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.crypton(ite): apply argon2 patch only in ghc 9.0.2
Date: Tue, 18 Jun 2024 14:37:33 +0000
Message-ID: <320614.rc1644581889@nixpkgs.nixlore.dev>
In-Reply-To: <320614.rc1644527034@nixpkgs.nixlore.dev>
References: <320614@nixpkgs.nixlore.dev> <320614.rc1644527034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320614#discussion_r1644581889
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -404,6 +401,13 @@ self: super: ({
>    # https://github.com/NixOS/nixpkgs/issues/149692
>    Agda = disableCabalFlag "optimise-heavily" super.Agda;
>  
> +} // lib.optionalAttrs (pkgs.stdenv.isAarch64 && super.ghc.version == "9.0.2") {

https://github.com/kazu-yamamoto/crypton/issues/35#issuecomment-2081407456
