From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 20:37:29 +0000
Message-ID: <381264.rc1951568055@nixpkgs.nixlore.dev>
In-Reply-To: <381264.rc1951559191@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.rc1951559191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951568055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2384,15 +2384,7 @@ self: super: {
> [...]
>    conduit-aeson = overrideCabal (drv: {
> -    postPatch = ''
> -      ${drv.postPatch or ""}
> -      rm Setup.hs
> -    '';
> -    # doctest suite uses doctest-parallel which still doesn't work in nixpkgs
> -    testTargets = [ "tests" ];
>    }) super.conduit-aeson;

Absolutely. I even remember thinking that while removing both pieces after each other.. "don't forget to drop the whole thing...".
