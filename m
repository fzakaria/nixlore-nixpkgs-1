From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zile: Fix build
Date: Sun, 12 Jan 2025 20:07:47 +0000
Message-ID: <373100.rc1912527407@nixpkgs.nixlore.dev>
In-Reply-To: <373100.rc1912430564@nixpkgs.nixlore.dev>
References: <373100@nixpkgs.nixlore.dev> <373100.rc1912430564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373100#discussion_r1912527407
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zile/package.nix b/pkgs/by-name/zi/zile/package.nix
> @@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
>    # fiddle with the terminal.
>    doCheck = false;
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";

`pkgsLLVM.zile` instead of `zile`. Or override `stdenv` with `clangStdenv`, might be faster.
