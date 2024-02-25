From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sun, 25 Feb 2024 12:37:04 +0000
Message-ID: <283123.rc1501812346@nixpkgs.nixlore.dev>
In-Reply-To: <283123.rc1501465555@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.rc1501465555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501812346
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

`lib.version.major gnat.version` returns `error: value is a string while a set was expected`, so this isn't working
