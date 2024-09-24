From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Tue, 24 Sep 2024 21:18:44 +0000
Message-ID: <335595.rc1774105879@nixpkgs.nixlore.dev>
In-Reply-To: <335595.rc1774068175@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.rc1774068175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1774105879
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -4,18 +4,23 @@
> [...]
>  , patches ? [ ]
>  , description ? null
>  , homepage ? null
>  , unpack ? false # whether to use fetchzip rather than fetchurl
>  }:
> +let
> +  licenses' = lib.optional (license != null) license ++ licenses;
> +  licenses'' = assert lib.assertMsg (lib.length licenses' > 0) "License(s) for ${url} must be specified"; licenses';

I think so! The point of the PR is that you're able to specify a license through two doors:

1. A singular license with the `license` argument
2. One or more licenses with the `licenses` argument

This PR unifies these two doors into one through treating the singular license as the first entry in `licenses`, if it exists.

The invariant which is maintained is that every package has a license.

I see no need to deprecate the `license` argument -- it's fine as long as there's a meaningful merge strategy, which @SuperSandro2000 has provided.
