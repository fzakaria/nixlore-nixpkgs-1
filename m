From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: split output
Date: Fri, 16 Aug 2024 12:03:38 +0000
Message-ID: <334825.rc1719755475@nixpkgs.nixlore.dev>
In-Reply-To: <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
References: <334825@nixpkgs.nixlore.dev> <334825.patch.9e1032c3fede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334825#discussion_r1719755475
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gperftools/default.nix b/pkgs/development/libraries/gperftools/default.nix
> @@ -51,6 +51,26 @@ stdenv.mkDerivation rec {
> [...]
> +mkdir -p $tcmalloc_minimal/lib
> +mkdir -p $static/lib
> +mv $lib/lib/*.a $static/lib/
> +mv $lib/lib/libtcmalloc_minimal.* $tcmalloc_minimal/lib/
> +
> +# Ensure that metadata files know about new locations
> +substituteInPlace $dev/lib/pkgconfig/libtcmalloc_minimal.pc --replace-fail $lib $tcmalloc_minimal
> +substituteInPlace $tcmalloc_minimal/lib/libtcmalloc_minimal.la --replace-fail $lib $tcmalloc_minimal

Afaiu `libtool` helpers should also go into `dev`, since they are somewhat of a precursor to `pkg-config` files.
