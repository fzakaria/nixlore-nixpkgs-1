From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vinegar: added segregrevert, mouselock patch for wine 9.2; vinegar 1.6.1 -> 1.7.3
Date: Fri, 16 Feb 2024 15:53:47 +0000
Message-ID: <289265.rc1492670917@nixpkgs.nixlore.dev>
In-Reply-To: <289265.rc1492446765@nixpkgs.nixlore.dev>
References: <289265@nixpkgs.nixlore.dev> <289265.rc1492446765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289265#discussion_r1492670917
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -8,22 +8,16 @@
> [...]
> -, wineWowPackages
> -, fetchpatch
> +, wine64Packages
>  }:
>  let
> -  # wine-staging doesn't support overrideAttrs for now
> -  wine = wineWowPackages.stagingFull.overrideDerivation (oldAttrs: {
> +  wine = wine64Packages.stable.overrideDerivation (oldAttrs: {

Okay, I've switched the wine version to staging since it has the required fixes and the patches from the flatpak can properly apply.
