From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tayga: fix build with gcc14
Date: Sat, 28 Dec 2024 19:52:16 +0000
Message-ID: <368877.rc1898980616@nixpkgs.nixlore.dev>
In-Reply-To: <368877.patch.cc2722730386@nixpkgs.nixlore.dev>
References: <368877@nixpkgs.nixlore.dev> <368877.patch.cc2722730386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368877#discussion_r1898980616
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tayga/package.nix b/pkgs/by-name/ta/tayga/package.nix
> @@ -5,15 +5,20 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    version = "0.9.2";
>    pname = "tayga";
>  
>    src = fetchurl {
> -    url = "http://www.litech.org/${pname}/${pname}-${version}.tar.bz2";
> +    url = "http://www.litech.org/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

May as well also swap out `pname` in the URL for hardcoding `tayga` since that seems commonly regarded as preferable (seeing as how if you _did_ change the package name, for some downstream derivative, you would _not_ want the sourcecode to be looked for at a different location).
