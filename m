From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix some more `sourceRoot`s
Date: Wed, 19 Mar 2025 16:51:32 +0000
Message-ID: <391287.rc2003818614@nixpkgs.nixlore.dev>
In-Reply-To: <391287.patch.992f59235337@nixpkgs.nixlore.dev>
References: <391287@nixpkgs.nixlore.dev> <391287.patch.992f59235337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391287#discussion_r2003818614
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
> @@ -45,7 +45,7 @@ let
>    };
>  in
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

Doesn’t `buildRustPackage` + `mkDerivation` support `(finalAttrs: …` now?
