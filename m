From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: revert suspicious commit from bad actor
Date: Sat, 30 Mar 2024 01:28:46 +0000
Message-ID: <300122.rc1544998493@nixpkgs.nixlore.dev>
In-Reply-To: <300122.patch.224a9a47b14d@nixpkgs.nixlore.dev>
References: <300122@nixpkgs.nixlore.dev> <300122.patch.224a9a47b14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300122#discussion_r1544998493
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -44,6 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/libarchive/libarchive/commit/3bd918d92f8c34ba12de9c6604d96f9e262a59fc.patch";
>        hash = "sha256-RM3xFM6S2DkM5DJ0kAba8eLzEXuY5/7AaU06maHJ6rM=";
>      })
> +    (fetchpatch {
> +      name = "revert-suspicious-commit-from-known-bad-actor.patch";
> +      url = "https://github.com/libarchive/libarchive/commit/e37efc16c8665f405182dd77eb1bbb32376f5484.patch";
> +      hash = "sha256-sjj0J7jkKr7+sRdww3awDOHsL8vlNs/cG5FVLSPIEWc=";
> +      revert = true;

There is a following PR to make it use `safe_printf` again, we could use that patch directly, instead of hand-crafting the revert patch. https://github.com/libarchive/libarchive/pull/2101
