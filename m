From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Sun, 29 Sep 2024 19:02:52 +0000
Message-ID: <335595.rc1780128255@nixpkgs.nixlore.dev>
In-Reply-To: <335595.rc1774068175@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.rc1774068175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1780128255
X-GitHub-Login: Ma27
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



So the thing is, `meta.license` is poorly named because it also allows a list of licenses. If people wrongly assume this is the case here, you'll end up with a malformed `meta` section.

> I expect the vast majority of cases to specify through the license door -- there's just one license

Also I don't see why you shouldn't use a list for a single element if having multiple values is a valid use-case.

I don't think we should leave APIs in a weird state, especially if there's a trivial way forward. Even though it's one of the lesser used builders, I think we already have enough weird things?
