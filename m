From: "DSOverlord" <DSOverlord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.7 -> 0.1.8
Date: Sun, 11 Aug 2024 09:38:07 +0000
Message-ID: <333708.rc1712948774@nixpkgs.nixlore.dev>
In-Reply-To: <333708.rc1712678223@nixpkgs.nixlore.dev>
References: <333708@nixpkgs.nixlore.dev> <333708.rc1712678223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333708#discussion_r1712948774
X-GitHub-Login: DSOverlord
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

Now I've checked, and no one in nixpkgs seems to be using "${src}/Cargo.lock", instead putting Cargo.lock in the package directory, so maybe I really rushed the replacement? Although I was able to build several packages in nixpkgs without errors by replacing lockFile with "${src}/Cargo.lock".
