From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: 0.41.0 -> 2.0.6
Date: Tue, 09 Jan 2024 21:10:58 +0000
Message-ID: <279832.rc1446616511@nixpkgs.nixlore.dev>
In-Reply-To: <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
References: <279832@nixpkgs.nixlore.dev> <279832.patch.e9a0f9b484bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279832#discussion_r1446616511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
> @@ -1,27 +1,29 @@
> [...]
> -}:
> -
> +{ lib, buildNpmPackage, fetchFromGitHub }:
>  buildNpmPackage rec {
>    pname = "immich-cli";
> -  version = "0.41.0";
> +  # version of immich and immich cli differes
> +  version = (builtins.fromJSON (builtins.readFile "${src}/cli/package.json")).version;

This is an *import from derivation* which is not allowed in nixpkgs.
