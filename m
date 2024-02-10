From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: Avoid re-enabling previously disabled tests
Date: Sat, 10 Feb 2024 14:56:03 +0000
Message-ID: <287794.rc1485153736@nixpkgs.nixlore.dev>
In-Reply-To: <287794.patch.72e03b91eaa7@nixpkgs.nixlore.dev>
References: <287794@nixpkgs.nixlore.dev> <287794.patch.72e03b91eaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287794#discussion_r1485153736
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1178,10 +1178,7 @@ self: super: builtins.intersectAttrs super {
>  
>    # Some hash implementations are x86 only, but part of the test suite.
>    # So executing and building it on non-x86 platforms will always fail.
> -  hashes = overrideCabal {
> -    doCheck = with pkgs.stdenv; hostPlatform == buildPlatform
> -      && buildPlatform.isx86;
> -  } super.hashes;
> +  hashes = dontCheckIf (!pkgs.stdenv.hostPlatform.isx86) super.hashes;

This also changes the conditions applied here slightly:
- The `hostPlatform == buildPlatform` check is essentially the same as the default in `mkDerivation`, which is `!isCross`. Therefore I left that out.
- The `isx86` check is changed from `buildPlatform` to `hostPlatform`, which to my understanding is semantically more correct. Not sure how that would work, but if the tests were run in a cross scenario, surely they would run on the host, not build, right? Since build == host anyway, this doesn't actually change anything in practice right now, though.
