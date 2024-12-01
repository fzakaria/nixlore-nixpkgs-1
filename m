From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv.mkDerivation: support output checks with and without structuredAttrs
Date: Sun, 01 Dec 2024 00:02:24 +0000
Message-ID: <357054.rc1864675075@nixpkgs.nixlore.dev>
In-Reply-To: <357054.patch.d37f90a2b3ca@nixpkgs.nixlore.dev>
References: <357054@nixpkgs.nixlore.dev> <357054.patch.d37f90a2b3ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357054#discussion_r1864675075
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -455,40 +493,16 @@ else let
> [...]
> -      allowedRequisites =
> -        mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
> +    }) // lib.optionalAttrs (!__structuredAttrs) (
> +      makeOutputChecks attrs
> +    ) // lib.optionalAttrs (__structuredAttrs) {
> +      outputChecks = builtins.listToAttrs (map (name: {
> +        inherit name;
> +        value = lib.zipAttrsWith (_: builtins.concatLists) [

The functions should be inherited from lib at the top of the file for improved perf
