From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Wed, 24 Jul 2024 18:43:11 +0000
Message-ID: <328785.rc1690275305@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.70d496510011@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.70d496510011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1690275305
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.3-binary.nix b/pkgs/development/compilers/ghc/9.6.3-binary.nix
> @@ -172,7 +173,9 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl binDistUsed.src;
>  
> -  nativeBuildInputs = [ perl ];
> +  # updateAutotoolsGnuConfigScriptsHook is necessary to build on native FreeBSD pending inclusion of
> +  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
> +  nativeBuildInputs = [ perl updateAutotoolsGnuConfigScriptsHook ];

Same here.
