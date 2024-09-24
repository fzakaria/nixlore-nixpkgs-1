From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Tue, 24 Sep 2024 21:41:06 +0000
Message-ID: <335595.rc1774125788@nixpkgs.nixlore.dev>
In-Reply-To: <335595.rc1774068175@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.rc1774068175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1774125788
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

It's a little odd, but not too bad, and a definite step up from the previous state of the world where it was impossible to specify more than one license.

I expect the vast majority of cases to specify through the license door -- there's just one license, and it's this one -- and a few specific cases where there's multiple licenses to use the `licenses` door, since they need to do so in order to mark their terms.

In any case, blocking the PR on forcing the majority of single cases where they are already perfectly in compliance to migrate to a plural form doesn't seem worth it to me at all. I think we ought to merge 🙂
