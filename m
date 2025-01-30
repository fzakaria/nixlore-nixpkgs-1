From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lifted-base: patch instead of jailbreaking in newer GHC
Date: Thu, 30 Jan 2025 08:45:03 +0000
Message-ID: <377899.rc1935220517@nixpkgs.nixlore.dev>
In-Reply-To: <377899.patch.396f1a6f5e05@nixpkgs.nixlore.dev>
References: <377899@nixpkgs.nixlore.dev> <377899.patch.396f1a6f5e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377899#discussion_r1935220517
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -265,7 +265,10 @@ self: super: {
>    cabal-plan = doJailbreak super.cabal-plan;
>  
>    # support for transformers >= 0.6
> -  fused-effects-readline = doJailbreak super.fused-effects-readline;
> +  lifted-base = appendPatch (fetchpatch {
> +    url = "https://github.com/basvandijk/lifted-base/pull/35/commits/6b61483ec7fd0d5d5d56ccb967860d42740781e8.patch";

Please convert the url to a more stable one.
