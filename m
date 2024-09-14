From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:19:14 +0000
Message-ID: <333923.rc1759769744@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.70c3f375a2d3@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.70c3f375a2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759769744
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -110,11 +110,23 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
>      !stdenv.isDarwin &&
>  
> +    # tests attempt to link .so files
> +    # https://github.com/dgibson/dtc/commit/dcef5f834ea34bcb9f8d0e86db1268fde52ead77
> +    !stdenv.hostPlatform.isStatic &&

This was fixed recently in master. You should be able to drop it (with a rebase?).
