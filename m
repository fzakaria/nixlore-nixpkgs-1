From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix clang-19 by using system libgit2 / lib
Date: Mon, 11 Nov 2024 21:17:11 +0000
Message-ID: <355124.rc1837213561@nixpkgs.nixlore.dev>
In-Reply-To: <355124.patch.bc96a0bc4f33@nixpkgs.nixlore.dev>
References: <355124@nixpkgs.nixlore.dev> <355124.patch.bc96a0bc4f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355124#discussion_r1837213561
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rav1e/package.nix b/pkgs/by-name/ra/rav1e/package.nix
> @@ -25,22 +22,19 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-Db7qb7HBAy6lniIiN07iEzURmbfNtuhmgJRv7OUagUM=";
>    };
>  
> +  env.ZLIB_NO_VENDOR = "1";

Nitpick: could this go below our inputs?
