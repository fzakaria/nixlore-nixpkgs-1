From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:42:45 +0000
Message-ID: <328785.rc1690274834@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.70d496510011@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.70d496510011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690274834
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -79,7 +80,9 @@ stdenv.mkDerivation rec {
>    }.${stdenv.hostPlatform.system}
>      or (throw "cannot bootstrap GHC on this platform"));
>  
> -  nativeBuildInputs = [ perl ];
> +  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
> +  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
> +  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ];

Same here. We could of course try to update the scripts upstream.
