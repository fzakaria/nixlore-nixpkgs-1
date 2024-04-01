From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: revert suspicious commit from bad actor
Date: Mon, 01 Apr 2024 02:43:01 +0000
Message-ID: <300122.rc1545906717@nixpkgs.nixlore.dev>
In-Reply-To: <300122.rc1544998493@nixpkgs.nixlore.dev>
References: <300122@nixpkgs.nixlore.dev> <300122.rc1544998493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300122#discussion_r1545906717
X-GitHub-Login: tomfitzhenry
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

Looks like the developers don't agree with those concerns: https://github.com/libarchive/libarchive/pull/1609#issuecomment-2027840959

I think we should use LeSuisse's original PR to use the project's patch: https://github.com/NixOS/nixpkgs/pull/300114#issuecomment-2029061938
