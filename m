From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fused-effects: jailbreak + unbreak dependents
Date: Wed, 20 Mar 2024 14:35:54 +0000
Message-ID: <297228.rc1532199243@nixpkgs.nixlore.dev>
In-Reply-To: <297228.rc1532087680@nixpkgs.nixlore.dev>
References: <297228@nixpkgs.nixlore.dev> <297228.rc1532087680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297228#discussion_r1532199243
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -108,6 +108,11 @@ self: super: {
>    # Jailbreaks for servant <0.20
>    servant-lucid = doJailbreak super.servant-lucid;
> 
> +  # support for transformers >= 0.6
> +  fused-effects-random = doJailbreak super.fused-effects-random;
> +  fused-effects-readline = doJailbreak super.fused-effects-readline;
> +  fused-effects-exceptions = doJailbreak super.fused-effects-exceptions;
> +

Yeah, that is true. This would be nicer if we finally had a more specific allowNewer function.

I think the work saved by putting this into configuration-common for future ghc versions outways the risk of erroneous jailbreaks on older ghcs.
