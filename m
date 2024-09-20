From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Fri, 20 Sep 2024 08:17:22 +0000
Message-ID: <341855.rc1768192968@nixpkgs.nixlore.dev>
In-Reply-To: <341855.rc1762269265@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.rc1762269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1768192968
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -53,25 +58,29 @@ let
> [...]
> +            inherit
> +              officialRelease
> +              gitRelease
> +              monorepoSrc
> +              version
> +              ;
> +          }
> +          // packageSetArgs # Allow overrides.

My thinking was that this involves conditional logic to pull in a different stdenv; that conditional logic still needs to apply. If the user wants to override `gcc12Stdenv` or `stdenv` they still can, through the original argument mechanism. What we don't want is to override the stdenv which has been conditionally set to gcc12Stdenv with the original stdenv.
