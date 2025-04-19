From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Sat, 19 Apr 2025 10:11:34 +0000
Message-ID: <400028.rc2051445851@nixpkgs.nixlore.dev>
In-Reply-To: <400028.patch.c244ac2560dd@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev> <400028.patch.c244ac2560dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#discussion_r2051445851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -128,7 +140,7 @@ rustPlatform.buildRustPackage rec {
>      chmod +x $out/nix-support/ld-wrapper.sh
>    '';
>  
> -  env = lib.optionalAttrs (pname == "rustup") {
> +  env = lib.optionalAttrs (finalAttrs.pname == "rustup") {

One question tho: do we even need this condition? At the moment, the recipe is not generic and is `callPackage`d only once in the entire repo (and is never `overrideAttrs`ed either). Should I remove it at all?
