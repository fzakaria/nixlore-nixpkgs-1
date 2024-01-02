From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghcjs: fix unevaluatable packages
Date: Tue, 02 Jan 2024 17:06:19 +0000
Message-ID: <278224.rc1439645183@nixpkgs.nixlore.dev>
In-Reply-To: <278224.rc1439241033@nixpkgs.nixlore.dev>
References: <278224@nixpkgs.nixlore.dev> <278224.rc1439241033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278224#discussion_r1439645183
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
> @@ -18,6 +18,8 @@ self: super:
>    inherit (self.ghc.bootPkgs)
>      jailbreak-cabal alex happy gtk2hs-buildtools rehoo hoogle;
>  
> +  llvmPackages = null;

Added a comment around it. AFAIU `llvmPackages` is inherited from `configuration-ghc-8.10.x.nix` (shared across `ghcjs` and upstream `8.10`) which defined it as `llvmPackages = pkgs.lib.dontRecurseIntoAttrs self.ghc.llvmPackages;`. As `ghcjs` does not define any `llvmPackages` that makes `llvmPackages` (and packages that depend on it) attribute in this file unevaluatable without the change to recover from an error.

The change fixed `llvmPackages` evaluation into a `null` and unbreaks evaluation of haskell dependent packages. They will likely still fail to build.
