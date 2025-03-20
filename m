From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Thu, 20 Mar 2025 16:46:19 +0000
Message-ID: <367406.rc2006059885@nixpkgs.nixlore.dev>
In-Reply-To: <367406.rc2006022687@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev> <367406.rc2006022687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#discussion_r2006059885
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1116,6 +1116,7 @@ mapAliases {
>    opendylan_bin = throw "opendylan_bin has been removed from nixpkgs as it was broken"; # Added 2024-07-15
>    openelec-dvb-firmware = throw "'openelec-dvb-firmware' has been renamed to/replaced by 'libreelec-dvb-firmware'"; # Converted to throw 2024-10-17
>    openethereum = throw "openethereum development has ceased by upstream. Use alternate clients such as go-ethereum, erigon, or nethermind"; # Added 2024-05-13
> +  openexr_3 = openexr; # Added 2025-03-12

> and let openexr = openexr_3?

you mean openexr_4 here? If yes, I'd say yes, that's what we should do, only because that is what is generally done in nixpkgs as far as I know. We only keep openexr_2 because we don't have any choice, but we would get rid of it as soon as no other package depends on it, what do you think?

It's always difficult to only have one version of widely used library in a package set. In the geospatial set of packages, we have the same "issue" with geos for instance.
