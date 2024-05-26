From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 11:48:09 +0000
Message-ID: <314670.rc1615171684@nixpkgs.nixlore.dev>
In-Reply-To: <314670.rc1615162478@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev> <314670.rc1615162478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#discussion_r1615171684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -49,7 +49,7 @@ stdenv.mkDerivation {
>    # A native compiler is needed to build tools needed at build time
>    depsBuildBuild = [ buildPackages.stdenv.cc perl ];
>  
> -  buildInputs = [ xz.bin bash libintl ]
> +  buildInputs = [ (lib.getBin xz) bash libintl ]

note: `xz.bin` was introduced in 2014 in https://github.com/NixOS/nixpkgs/commit/3ec413ceced044131825c090f29a48768b562797#diff-bea856dc5528c15510a6ac9eafd6765a6608ff351b3f77b75c2eb1cd7d68eb14 as part of #7701
