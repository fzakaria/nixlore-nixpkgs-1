From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: Add revision argument to callHackageDirect
Date: Sun, 28 Jan 2024 11:13:06 +0000
Message-ID: <284490.rc1468822899@nixpkgs.nixlore.dev>
In-Reply-To: <284490.patch.747424168cd2@nixpkgs.nixlore.dev>
References: <284490@nixpkgs.nixlore.dev> <284490.patch.747424168cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284490#discussion_r1468822899
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -635,7 +639,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
>  
>        Type: drv -> drv
>      */
> -    forceLlvmCodegenBackend = haskellLib.overrideCabal (drv: {
> +    forceLlvmCodegenBackend = overrideCabal (drv: {

Small cleanup, because overrideCabal is in scope already.
