From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Thu, 14 Nov 2024 13:49:38 +0000
Message-ID: <355652.rc1842254378@nixpkgs.nixlore.dev>
In-Reply-To: <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1842254378
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
> @@ -1,28 +1,59 @@
> [...]
> +}:
> +let
> +  version = import ./version.nix;
> +  availableFamilies = import ./hashes.nix;
>  
> -stdenvNoCC.mkDerivation rec {
> +  selectedFamilies =
> +    if (families == [ ]) then

Honestly I think we should make `families` a lambda that takes the list of families and returns a subset of it — would be much simpler logically since the input will just default to `x: x`
