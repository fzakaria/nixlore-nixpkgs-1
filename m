From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 15:59:18 +0000
Message-ID: <383165.rc2251915361@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2231694875@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2231694875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251915361
X-GitHub-Login: sternenseemann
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

We already build a stage2 compiler for `pkgsStatic` and friends: <https://github.com/NixOS/nixpkgs/blob/963a110cd9e0ca4a387311d430d8618dfdf7881a/pkgs/development/compilers/ghc/common-hadrian.nix#L130-L137>

The logic around `internal-interpreter` is just broken in Hadrian and I haven't yet figured out how to fix it. I've started working on that at some point, but got discouraged since I couldn't even get relatively trivial changes to hadrian reviewed and merged.
