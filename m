From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 17:26:28 +0000
Message-ID: <383165.rc2252171472@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2231694875@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2231694875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2252171472
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -596,6 +598,15 @@ stdenv.mkDerivation (
>            "-j$NIX_BUILD_CORES"
>            ${lib.escapeShellArgs hadrianSettings}
>          )
> +      ''
> +      # "native cross", e.g. pkgsStatic & co, should not be treated as "cross" by hadrian / GHC, otherwise
> +      # the internal interpreter and iserve are not built, and Template Haskell will not be supported.

IIRC, I experimented with forcing a Stage 2 compiler for the "native cross" case a long time ago, but this also creates all kind of problems with Hadrian. So even if this was fixed upstream by taking the "Stage 2" we ask for seriously, it still would do a lot of bad things based on the cross compilation flag :/
