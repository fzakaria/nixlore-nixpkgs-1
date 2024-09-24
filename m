From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Tue, 24 Sep 2024 21:29:45 +0000
Message-ID: <335595.rc1774116137@nixpkgs.nixlore.dev>
In-Reply-To: <335595.rc1774068175@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.rc1774068175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1774116137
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

Isn't it a little weird to have two ways of achieving the same thing? Especially if the `license` just gets prepended to the list of other licenses?

While I do think we should leave it that way for now, I think it makes sense to actually deprecate the `license` arg.
