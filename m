From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.some: build on ghc < 9.8
Date: Fri, 21 Feb 2025 20:41:26 +0000
Message-ID: <382159.rc1966144655@nixpkgs.nixlore.dev>
In-Reply-To: <382159.rc1956823899@nixpkgs.nixlore.dev>
References: <382159@nixpkgs.nixlore.dev> <382159.rc1956823899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382159#discussion_r1966144655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2740,6 +2740,11 @@ self: super: {
>      })
>    ] super.hailgun;
>  
> +  some =
> +    if lib.versionAtLeast pkgs.haskell.packages.ghc96.ghc.version self.ghc.version

Historically, we've just copied such overrides into all the relevant versioned overlay files which solves this problem, too.
