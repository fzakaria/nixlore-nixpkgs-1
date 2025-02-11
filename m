From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] haskellPackages: clean up overrides (part 2)
Date: Tue, 11 Feb 2025 20:32:00 +0000
Message-ID: <381264.rc1951559191@nixpkgs.nixlore.dev>
In-Reply-To: <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev> <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264#discussion_r1951559191
X-GitHub-Login: sternenseemann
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

Can be dropped altogether now, right?
