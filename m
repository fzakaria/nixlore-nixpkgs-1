From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make fetchpatch urls reproducible
Date: Tue, 11 Jun 2024 16:38:50 +0000
Message-ID: <318783.rc1635187369@nixpkgs.nixlore.dev>
In-Reply-To: <318783.patch.7e9245b3de65@nixpkgs.nixlore.dev>
References: <318783@nixpkgs.nixlore.dev> <318783.patch.7e9245b3de65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318783#discussion_r1635187369
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -131,8 +131,10 @@ self: super: {
>    hip = appendConfigureFlag "--ghc-options=-fsimpl-tick-factor=200" super.hip;
>  
>    # Fix build with text-2.x.
> -  libmpd = appendPatch (pkgs.fetchpatch
> -      { url = "https://github.com/vimus/libmpd-haskell/pull/138.patch";
> +  libmpd = appendPatch

attribute path of this is `haskell.packages.ghc98.libmpd` for the commit message.
