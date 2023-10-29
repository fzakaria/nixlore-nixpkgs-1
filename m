From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_18: fix build with clang 16
Date: Sun, 29 Oct 2023 13:40:36 +0000
Message-ID: <263847.rc1375439946@nixpkgs.nixlore.dev>
In-Reply-To: <263847.rc1375439251@nixpkgs.nixlore.dev>
References: <263847@nixpkgs.nixlore.dev> <263847.rc1375439251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263847#discussion_r1375439946
X-GitHub-Login: reckenrode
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

Copy-paste mistake. It’s the same solution as nodejs_14 copied into nodejs_18. I can push an update that corrects the comment.
