From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 02:01:29 +0000
Message-ID: <349436.rc1805717585@nixpkgs.nixlore.dev>
In-Reply-To: <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1805717585
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, kernel }:
>  let
> -  version = "1.0.2";
> +  version = "1.0.4";
>    sha256 = "sha256-DWUjQmoojkzFv1p4Xyt0kOwwqQ216ocO5yR/ujhhMPA=";

When the version changes, the hash needs to be updated as well.  The easiest way to determine what the hash value should be is to set it to the empty string, then just attempt the build:

    cd nixpkgs.git
    nix-build . -QA linuxPackages.system76-io --no-out-link

The build will fail and give you the correct value to put in here.

This is an exceedingly common Nix footgun.  For most packages, if you bump the version but don't update the hash, the build will *silently* continue using the old source tarball.  This is because the package's derivation depends on a source derivation (i.e. containing the source tree) called e.g. `/nix/store/a36b9a0...-source` that is a *fixed-output derivation*, meaning that if that output hash + name already exists in the Nix store (and it will if you've already built the old version of the package at some point), then it just continues using it, despite the upstream source URL (i.e. the source derivation's inputs) changing (which would normally trigger Nix to rebuild something).  Fixed-output derivations are used for validation and so that URLs can be changed without triggering mass rebuilds.
