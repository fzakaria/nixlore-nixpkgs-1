From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Wed, 17 Jan 2024 05:06:48 +0000
Message-ID: <280118.rc1454594160@nixpkgs.nixlore.dev>
In-Reply-To: <280118.rc1452919712@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.rc1452919712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1454594160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -56,8 +60,15 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  # partly inspired by https://github.com/obsidiansystems/solana-bridges/blob/develop/default.nix#L29
> -  inherit cargoHash;
> +  patches = [ ./rustc-1.7x.patch ];

if fetchpatch seems to be doing the wrong thing, it might be because the hash is stale. if you modify includes, you also need to reset the hash otherwise you'll get stale data.
