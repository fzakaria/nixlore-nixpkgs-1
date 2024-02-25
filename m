From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sun, 25 Feb 2024 13:05:10 +0000
Message-ID: <283123.rc1501817518@nixpkgs.nixlore.dev>
In-Reply-To: <283123.rc1501465555@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.rc1501465555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501817518
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -1,29 +1,49 @@
> [...]
>  , gnatcoll-core
>  , gprbuild
>  , python3
>  , ocamlPackages
>  , makeWrapper
>  }:
> +let
> +  gnat_version = builtins.substring 0 2 "${gnat.version}";

Sorry for the noise.
There was a spelling error leading to the error message: `version` -> `versions` as below in the comment.
