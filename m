From: "sugar700-old" <sugar700-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.7 -> 0.1.8
Date: Mon, 12 Aug 2024 07:36:35 +0000
Message-ID: <333708.rc1713290441@nixpkgs.nixlore.dev>
In-Reply-To: <333708.rc1712678223@nixpkgs.nixlore.dev>
References: <333708@nixpkgs.nixlore.dev> <333708.rc1712678223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333708#discussion_r1713290441
X-GitHub-Login: sugar700-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -20,19 +20,20 @@
> [...]
> -    hash = "sha256-EdlOGL9RdO77HnZxv2UpPwrJdFH8qPrPSRtkBBV167s=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-13xynDWoOqogUKZTf6lz267hEQGdCE+BE6acs2G3j8k=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

the proposed implementation won't work as [ifd is disallowed in nixpkgs](https://github.com/NixOS/nixpkgs/tree/master/pkgs#import-from-derivation), and depending on a file from the source repository would add a dependency on output of `fetchFromGitHub` derivation above (as `buildRustCrate` reads this file from nix)
