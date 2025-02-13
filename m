From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.BioExtAlign: bug fix and add test
Date: Thu, 13 Feb 2025 21:33:08 +0000
Message-ID: <380488.rc1955243801@nixpkgs.nixlore.dev>
In-Reply-To: <380488.patch.ebe61cdf1f3b@nixpkgs.nixlore.dev>
References: <380488@nixpkgs.nixlore.dev> <380488.patch.ebe61cdf1f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380488#discussion_r1955243801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -20,16 +17,30 @@ buildPerlPackage rec {
> [...]
> +    ./no-implicit-function.patch
> +    # Tests needs other parts of BioExt, disabling them
> +    ./disable-other-tests.patch
> +    ./fprintf.patch
> +  ];
>  
>    # Do not install other Bio-ext packages
> +  # export CFLAGS="-Wno-implicit-function-declaration $CFLAGS"

Is this supposed to stay?
