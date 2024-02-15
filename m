From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapper: 3.0.0 -> 3.5.3, add darwin platform
Date: Thu, 15 Feb 2024 19:52:58 +0000
Message-ID: <288608.rc1491568388@nixpkgs.nixlore.dev>
In-Reply-To: <288608.rc1491566385@nixpkgs.nixlore.dev>
References: <288608@nixpkgs.nixlore.dev> <288608.rc1491566385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288608#discussion_r1491568388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
> @@ -2,34 +2,47 @@
> [...]
>      repo = "keymapper";
>      rev = finalAttrs.version;
> -    hash = "sha256-X2Qk/cAczdkteB+6kyURGjvm1Ryio6WHj3Ga2POosCA=";
> +    hash = "sha256-CfZdLeWgeNwy9tEJ3UDRplV0sRcKE4J6d3CxC9gqdmE=";
>    };
>  
> -  # all the following must be in nativeBuildInputs
> +  patches = lib.optional stdenv.isDarwin [

There's a difference between `lib.optional` and `lib.optionals`.

In this case, I will require to change to `lib.optionals`.
