From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Tue, 15 Jul 2025 19:11:23 +0000
Message-ID: <424958.rc2208444897@nixpkgs.nixlore.dev>
In-Reply-To: <424958.patch.0bdf7470ff7d@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.patch.0bdf7470ff7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2208444897
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -1,18 +1,23 @@
> [...]
>    pname = "pkgconf";
> -  version = "2.4.3";
> +  version = "2.5.1";
>  
> -  src = fetchurl {
> -    url = "https://distfiles.dereferenced.org/pkgconf/pkgconf-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-USA9me1XP6c0S/B8pibxDHzAlOCEasSqACO9DIPCWkE=";
> +  src = fetchFromGitHub {

`pkgconf` is used for darwin bootstrap and is planned to be used in linux stdenv too (#334195), so it cannot use `fetchFromGitHub` as it's not available during bootstrap. Please use `fetchurl` as you did initially. Sorry for the back and forth.
