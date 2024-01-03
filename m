From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghcjs: fix unevaluatable packages
Date: Wed, 03 Jan 2024 17:17:48 +0000
Message-ID: <278224.rc1440698233@nixpkgs.nixlore.dev>
In-Reply-To: <278224.rc1439241033@nixpkgs.nixlore.dev>
References: <278224@nixpkgs.nixlore.dev> <278224.rc1439241033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278224#discussion_r1440698233
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
> @@ -18,6 +18,8 @@ self: super:
>    inherit (self.ghc.bootPkgs)
>      jailbreak-cabal alex happy gtk2hs-buildtools rehoo hoogle;
>  
> +  llvmPackages = null;

There is code that explicitly checks if `llvmPackages` is null, so that won't work. I don't care how this is solved, but `llvmPackages = {}` won't work.
