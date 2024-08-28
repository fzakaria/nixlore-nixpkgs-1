From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: require big-parallel for building
Date: Wed, 28 Aug 2024 21:16:12 +0000
Message-ID: <338001.rc1735299918@nixpkgs.nixlore.dev>
In-Reply-To: <338001.patch.b95b048fbe2c@nixpkgs.nixlore.dev>
References: <338001@nixpkgs.nixlore.dev> <338001.patch.b95b048fbe2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338001#discussion_r1735299918
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
> @@ -78,6 +78,9 @@ rustPlatform.buildRustPackage rec {
>      rust-jemalloc-sys
>    ];
>  
> +  # can take over 4 hours on 2 cores and needs 16GB+ RAM
> +  requiredSystemFeatures = [ "big-parallel" ];
> +

nitpick: In most packages, this is placed before `passthru` or `meta`, currently it’s a bit in the middle between build-recipe related things.
