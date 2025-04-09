From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage: add gitDepsLockfiles parameter
Date: Wed, 09 Apr 2025 14:21:00 +0000
Message-ID: <397116.rc2035487851@nixpkgs.nixlore.dev>
In-Reply-To: <397116.patch.50059ef364b7@nixpkgs.nixlore.dev>
References: <397116@nixpkgs.nixlore.dev> <397116.patch.50059ef364b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397116#discussion_r2035487851
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -208,9 +209,12 @@
> [...]
>        forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
> +      gitDepsLockfiles_ = lib.mapAttrs' (
> +        name: value: lib.nameValuePair ("NIX_NODEJS_BUILDNPMPACKAGE_LOCKFILE_" + name) value
> +      ) gitDepsLockfiles;
>      in
>      stdenvNoCC.mkDerivation (
> -      args
> +      (lib.filterAttrs (name: value: name != "gitDepsLockfiles") args)

`removeAttrs`?
