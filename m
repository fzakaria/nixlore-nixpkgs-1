From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] geoserver: 2.27.0 -> 2.27.1
Date: Mon, 23 Jun 2025 18:52:47 +0000
Message-ID: <419147.rc2162333768@nixpkgs.nixlore.dev>
In-Reply-To: <419147.rc2162254382@nixpkgs.nixlore.dev>
References: <419147@nixpkgs.nixlore.dev> <419147.rc2162254382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419147#discussion_r2162333768
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geoserver/package.nix b/pkgs/by-name/ge/geoserver/package.nix
> @@ -10,20 +10,14 @@
> [...]
> -  version = "2.27.0";
> +  version = "2.27.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/geoserver/GeoServer/${version}/geoserver-${version}-bin.zip";
> -    hash = "sha256-bhL+u+BoKgW2cwOXEzaq0h07dKFz9u9WB2jW8nAF0vI=";
> +    url = "mirror://sourceforge/geoserver/GeoServer/${finalAttrs.version}/geoserver-${finalAttrs.version}-bin.zip";
> +    hash = "sha256-7IrnznWa5NI/2gFHVTRQ0IerOkodStbr0aGpKPpeLQk=";

The finalAttrs change is in master already:  see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ge/geoserver/package.nix and https://github.com/NixOS/nixpkgs/commit/d75957a3bbc310475425c9042174225c837f9473#diff-1d7bc4b353a8e9096618e178650cf3441a3121f8d70b535949336039c910bec0.

I didn't cherry-pick that commit because, since it is a treewide, it also contains modifications of 20 unrelated files. I should have removed the `rec` though; I'll do so shortly.
