From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Tue, 03 Sep 2024 14:59:41 +0000
Message-ID: <328785.rc1742226685@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.c812bce50c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1742226685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
> @@ -204,7 +205,9 @@ stdenv.mkDerivation rec {
>    #           https://gitlab.haskell.org/ghc/ghc/-/issues/20059
>    #       and update this comment accordingly.
>  
> -  nativeBuildInputs = [ perl ]
> +  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
> +  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
> +  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ]

`updateAutotoolsGnuConfigScriptsHook` won't fly with GHC. GHC doesn't ship a `config.sub` script that was included in *any* upstream release of autoconf, so `updateAutotoolsGnuConfigScriptsHook` reverts changes to the script we need.
