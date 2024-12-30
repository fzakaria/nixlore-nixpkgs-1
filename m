From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 13:04:40 +0000
Message-ID: <369323.rc1899531093@nixpkgs.nixlore.dev>
In-Reply-To: <369323.rc1899516777@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.rc1899516777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899531093
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
> @@ -2,28 +2,37 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cgdb";
>    version = "0.8.0";
>  
>    src = fetchurl {
> -    url = "https://cgdb.me/files/${pname}-${version}.tar.gz";
> +    url = "https://cgdb.me/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

Thanks, fixed :+1:
