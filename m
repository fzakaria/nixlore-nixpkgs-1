From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed: Fix runtime error with libgpg-error
Date: Mon, 21 Oct 2024 12:11:48 +0000
Message-ID: <349880.rc1808675104@nixpkgs.nixlore.dev>
In-Reply-To: <349880.rc1807910496@nixpkgs.nixlore.dev>
References: <349880@nixpkgs.nixlore.dev> <349880.rc1807910496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349880#discussion_r1808675104
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
> @@ -2,8 +2,63 @@
> [...]
> +, fribidi
> +, harfbuzz
> +, freetype
> +, libthai
> +, e2fsprogs
> +, zlib
> +, libp11
> +, xorg

Uh... This suggestion is missing including `libgpg-error` package...
```diff
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -3,6 +3,7 @@
 , src
 , meta
 , appimageTools
+, libgpg-error
 }:

 let
```
