From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Thu, 14 Nov 2024 13:50:18 +0000
Message-ID: <355652.rc1842255369@nixpkgs.nixlore.dev>
In-Reply-To: <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1842255369
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
> @@ -1,28 +1,59 @@
> [...]
> -    hash = "sha256-/aR3bu03VxenSPed6EqrGoPjWCcKT//MVtb9OC8tSRs=";
> -  };
> +  srcs = builtins.map (
> +    family:
> +    fetchzip {
> +      url = "https://github.com/IBM/plex/releases/download/%40ibm%2Fplex-${family}%40${version}/ibm-plex-${family}.zip";
> +      outputHash = availableFamilies.${family};
> +      outputHashAlgo = "sha256";

This shouldn't be necessary if you use SRI hashes :p (also `s/outputHash/hash/`)
