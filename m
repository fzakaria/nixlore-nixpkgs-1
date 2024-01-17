From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: 1.10 -> 1.16
Date: Wed, 17 Jan 2024 14:46:53 +0000
Message-ID: <280118.rc1455757544@nixpkgs.nixlore.dev>
In-Reply-To: <280118.patch.5c5c0fba212f@nixpkgs.nixlore.dev>
References: <280118@nixpkgs.nixlore.dev> <280118.patch.5c5c0fba212f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280118#discussion_r1455757544
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana-validator/default.nix b/pkgs/applications/blockchains/solana-validator/default.nix
> @@ -56,8 +61,22 @@ rustPlatform.buildRustPackage rec {
>      inherit hash;
>    };
>  
> -  # partly inspired by https://github.com/obsidiansystems/solana-bridges/blob/develop/default.nix#L29
> -  inherit cargoHash;
> +  # fix build with rust 1.70+

Wouldn't be using ``name = "rustc-1.7x.patch";`` better?
