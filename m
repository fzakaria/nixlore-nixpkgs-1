From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell package compact is not broken.
Date: Sat, 09 Dec 2023 22:42:03 +0000
Message-ID: <273212.rc1421604719@nixpkgs.nixlore.dev>
In-Reply-To: <273212.patch.78130cbca849@nixpkgs.nixlore.dev>
References: <273212@nixpkgs.nixlore.dev> <273212.patch.78130cbca849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273212#discussion_r1421604719
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -69026,7 +69026,6 @@ self: {
>         description = "Non-GC'd, contiguous storage for immutable data structures";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;
> -       broken = true;

So that this change does not get overwritten, please remove `compact` from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh`.
