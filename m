From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Reinstate overriding across whole package set
Date: Fri, 20 Sep 2024 15:40:08 +0000
Message-ID: <341855.rc1768832447@nixpkgs.nixlore.dev>
In-Reply-To: <341855.rc1762269265@nixpkgs.nixlore.dev>
References: <341855@nixpkgs.nixlore.dev> <341855.rc1762269265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341855#discussion_r1768832447
X-GitHub-Login: paparodeo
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

>  What we don't want is to override the stdenv which has been conditionally set to gcc12Stdenv with the original stdenv.

i think that is exactly what we want -- an override that does an override. anyway, i don't think this needs needs to hold up merging given it is pretty minor and the llvm which pins gcc12 will eventually get dropped.
