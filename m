From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Fri, 25 Apr 2025 22:44:08 +0000
Message-ID: <392544.rc2060972428@nixpkgs.nixlore.dev>
In-Reply-To: <392544.rc2060925171@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.rc2060925171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2060972428
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,149 @@
> [...]
> +  withoutLuksanSolvers ? false,
> +  # Build static on-demand
> +  withStatic ? stdenv.hostPlatform.isStatic,
>  
> -stdenv.mkDerivation rec {
> +  # v2.8.0 introduced a regression where testing on Linux platforms fails with a buffer overflow
> +  # when compiled with -D_FORTIFY_SOURCE=3.
> +  # This was deemed to be a compiler false positive by the library's author in https://github.com/stevengj/nlopt/issues/563.

The regression first emerged when compiling 2.10.0 for nixpkgs, so it is still needed. At the bottom, there is someone who apparently could reproduce it, so it seems we're not alone.
