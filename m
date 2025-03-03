From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.some: build on ghc < 9.8
Date: Mon, 03 Mar 2025 12:27:18 +0000
Message-ID: <382159.rc1977434992@nixpkgs.nixlore.dev>
In-Reply-To: <382159.rc1956823899@nixpkgs.nixlore.dev>
References: <382159@nixpkgs.nixlore.dev> <382159.rc1956823899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382159#discussion_r1977434992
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

> Long-term, do you think we want to move away from per-ghc override file to per-override ghc checks? (similarly to my cabal2nix conditionals work, which would automatically handle this particular conditional dep)

I agree.

For now, I've chosen to do the stupid thing d7e772681966e508a0ff4146d3aa9683dfea8591.
