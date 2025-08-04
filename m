From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:33:07 +0000
Message-ID: <383165.rc2251999274@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2231694875@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2231694875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2251999274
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

Seems like I spoke too soon:

```ShellSession
> nix-build -A pkgsStatic.haskell.packages.native-bignum.ghc910.ghc && ./result/bin/x86_64-unknown-linux-musl-ghc --info | grep Stage
/nix/store/49hznsgmj4dc9dmx4g19qjja7w985v46-x86_64-unknown-linux-musl-ghc-native-bignum-9.10.2
 ,("Stage","1")
```

So Hadrian seems to knock finalStage down in this situation silently which sucks very much. I haven't been able to tell how this works exactly yet. Seems like it's time to revert https://github.com/NixOS/nixpkgs/pull/283773.
