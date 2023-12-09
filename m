From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.scat: unbreak
Date: Sat, 09 Dec 2023 22:36:09 +0000
Message-ID: <273211.rc1421604114@nixpkgs.nixlore.dev>
In-Reply-To: <273211.patch.d3fcf59b678b@nixpkgs.nixlore.dev>
References: <273211@nixpkgs.nixlore.dev> <273211.patch.d3fcf59b678b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273211#discussion_r1421604114
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -262949,7 +262949,6 @@ self: {
>         platforms = lib.platforms.x86;
>         hydraPlatforms = lib.platforms.none;
>         mainProgram = "scat";
> -       broken = true;

So that this change does not get overwritten, please remove `scat` from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh`.
