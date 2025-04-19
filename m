From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Sat, 19 Apr 2025 11:55:30 +0000
Message-ID: <400028.rc2051461726@nixpkgs.nixlore.dev>
In-Reply-To: <400028.rc2051445851@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev> <400028.rc2051445851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#discussion_r2051461726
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

Okay, I've deleted it. `pname` isn't the kinda attr that gets overridden often, so no need to check against it here
