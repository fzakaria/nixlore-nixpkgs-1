From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Tue, 06 Aug 2024 14:13:48 +0000
Message-ID: <331580.rc1705618943@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019369@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1705618943
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -24,22 +23,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    installShellFiles
> -    pandoc
> -  ];
> +  nativeBuildInputs = lib.optionals withManpage [ pandoc ];
>  
>    makeFlags = [
>      "VERSION=${finalAttrs.version}"
> +    "DESTDIR=${placeholder "out"}"

DESTDIR is not recommended on Nixpkgs.

https://www.gnu.org/prep/standards/html_node/DESTDIR.html

According to GNU Coding Standards, DESTDIR is to be treated as a temporary location.
This is useful for other package distributions that release packages as `.tar.Z` files, but in Nixpkgs we just install everything under PREFIX (eventually splitting things by setting ´MANDIR=$outputMan´ etc.).
