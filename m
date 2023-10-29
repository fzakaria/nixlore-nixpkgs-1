From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_18: fix build with clang 16
Date: Sun, 29 Oct 2023 14:13:36 +0000
Message-ID: <263847.rc1375445446@nixpkgs.nixlore.dev>
In-Reply-To: <263847.rc1375439251@nixpkgs.nixlore.dev>
References: <263847@nixpkgs.nixlore.dev> <263847.rc1375439251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263847#discussion_r1375445446
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -1,8 +1,20 @@
> -{ callPackage, fetchpatch, openssl, python3, enableNpm ? true }:
> +{ callPackage, lib, overrideCC, pkgs, buildPackages, fetchpatch, openssl, python3, enableNpm ? true }:
>  
>  let
> +  # Clang 16+ cannot build Node v14 due to -Wenum-constexpr-conversion errors.

Thank you. An update wasn't necessary; I'm just an eager onlooker from the peanut gallery.
