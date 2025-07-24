From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est: 0-unstable-2021-06-22 -> 2.8.7
Date: Thu, 24 Jul 2025 00:14:40 +0000
Message-ID: <415439.rc2226989986@nixpkgs.nixlore.dev>
In-Reply-To: <415439.rc2226955333@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev> <415439.rc2226955333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439#discussion_r2226989986
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p4/p4est/package.nix b/pkgs/by-name/p4/p4est/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  postPatch = ''
> +    echo $version > .tarball-version
> +
> +    substituteInPlace Makefile.am \
> +      --replace-fail "@P4EST_SC_AMFLAGS@" "-I ${p4est-sc}/share/aclocal"

No, this is needed in combine with --with-sc=${p4est-sc} building with external p4est-sc.
Another optional way to build p4est is to fetch tarbar from https://p4est.github.io/release/p4est-2.8.7.tar.gz
and build with vendored p4est-sc, which we need not to patch the Makefile.am.
