From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sun, 14 Jul 2024 00:28:11 +0000
Message-ID: <307880.rc1676981523@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.79f5f9bf1b80@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.79f5f9bf1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676981523
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -151,19 +151,12 @@ let
> [...]
>  
>          otool = cc.bintools.bintools;
> +        install_name_tool = cc.bintools.bintools;
>  
> -        # GHC needs install_name_tool on all darwin platforms. On aarch64-darwin it is
> -        # part of the bintools wrapper (due to codesigning requirements), but not on
> -        # x86_64-darwin. We decide based on target platform to have consistent tools
> -        # across all GHC stages.

This comment needs to be rephrased and replace the one for strip below. (In all touched files.) Having the information in a comment is better than piecing it together from a deleted comment and the commit message :)
