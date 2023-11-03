From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc.libgcc: compare host and target platforms, rather than their triples
Date: Fri, 03 Nov 2023 06:54:45 +0000
Message-ID: <264976.rc1381212449@nixpkgs.nixlore.dev>
In-Reply-To: <264976.rc1380213796@nixpkgs.nixlore.dev>
References: <264976@nixpkgs.nixlore.dev> <264976.rc1380213796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264976#discussion_r1381212449
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    # Note: Bison is needed because the patches above modify parse.y.
> -  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  depsBuildBuild = [ stdenv ];

> Why this change?

Because `!(buildPackages.stdenv.cc?__spliced)`.

See https://github.com/NixOS/nixpkgs/pull/264992 for the test case.

The reproducer requires two platforms which have the same triple but aren't `==`-equal to each other.  People are creating them on their own and getting burned by this.  Latest example:

- https://github.com/NixOS/nixpkgs/issues/265121

There aren't any in `lib.systems.examples`, so #264992 adds one in order to be able to answer your question "why this change".
