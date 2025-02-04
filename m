From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Tue, 04 Feb 2025 08:21:39 +0000
Message-ID: <377954.rc1940706811@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#discussion_r1940706811
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -195,11 +195,19 @@ in
> [...]
> +        miso = nativePlatforms;
> +        reflex-dom = nativePlatforms;
> +      };
> +    in
> +    mapTestOnCross systems.examples.ghcjs {
> +      haskell.packages.ghcjs.hello = nativePlatforms;
> +      haskell.packages.native-bignum.ghcHEAD = testPkgs;
> +      haskellPackages = testPkgs;

whats the difference between the first and the second occurrence of hello?
