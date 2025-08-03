From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Sun, 03 Aug 2025 16:33:03 +0000
Message-ID: <383165.rc2250041777@nixpkgs.nixlore.dev>
In-Reply-To: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.patch.abd801591520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2250041777
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -335,7 +335,9 @@ let
>    inherit (stdenv) buildPlatform hostPlatform targetPlatform;
>  
>    # TODO(@Ericson2314) Make unconditional
> -  targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
> +  targetPrefix = lib.optionalString (
> +    !hostPlatform.canExecute targetPlatform

Also here, technically, you'd compare `system` or `config`, but I don't think we should be encouraging this behavior from Hadrian. I'd much prefer to force `targetPrefix`.
