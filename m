From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.10.8 -> 1.12.0
Date: Mon, 26 Feb 2024 13:51:08 +0000
Message-ID: <291173.rc1502647842@nixpkgs.nixlore.dev>
In-Reply-To: <291173.patch.cde7a8acb2ea@nixpkgs.nixlore.dev>
References: <291173@nixpkgs.nixlore.dev> <291173.patch.cde7a8acb2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291173#discussion_r1502647842
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cld2/package.nix b/pkgs/by-name/cl/cld2/package.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, fetchpatch
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

We are not using `finalAttrs` anywhere so please either remove it or rename to `_finalAttrs` to avoid warnings about unused variables.
