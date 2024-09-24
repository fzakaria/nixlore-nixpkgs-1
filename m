From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudApps: allow specific multiple licenses
Date: Tue, 24 Sep 2024 20:42:31 +0000
Message-ID: <335595.rc1774069994@nixpkgs.nixlore.dev>
In-Reply-To: <335595.rc1774068175@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev> <335595.rc1774068175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595#discussion_r1774069994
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

I don't understand Maximilian -- that's what this code does, as I read it. In fact, if a license isn't specified, eval will fail, which is quite loud.
