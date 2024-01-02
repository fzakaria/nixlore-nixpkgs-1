From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghcjs: fix unevaluatable packages
Date: Tue, 02 Jan 2024 17:16:48 +0000
Message-ID: <278224.rc1439653740@nixpkgs.nixlore.dev>
In-Reply-To: <278224.rc1439241033@nixpkgs.nixlore.dev>
References: <278224@nixpkgs.nixlore.dev> <278224.rc1439241033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278224#discussion_r1439653740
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

AFAIU that would still fail the evaluation:

```
nix-repl> pkgs.lib.dontRecurseIntoAttrs null
error:
       … in the left operand of the update (//) operator

         at /home/slyfox/dev/git/nixpkgs-haskell-updates/lib/attrsets.nix:1180:11:

         1179|     attrs:
         1180|     attrs // { recurseForDerivations = false; };
             |           ^
         1181|

       error: value is null while a set was expected
```
       
Would it also need a tweak of `configuration-ghc-8.10.x.nix`?
