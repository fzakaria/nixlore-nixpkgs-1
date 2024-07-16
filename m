From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 16 Jul 2024 23:51:12 +0000
Message-ID: <307880.rc1680184679@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676981523@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676981523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1680184679
X-GitHub-Login: reckenrode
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

I take it using `bintools.isGNU` is unreliable? If not, I can update the GHC files to check `cc.bintools.isGNU || stdenv.targetPlatform.isDarwin`. Otherwise, I’d like to keep the changes just to Darwin to avoid increasing the scope of this PR more.

(Also, please let me know if any more revisions are needed to the comments I added to GHC regarding `install_name_tool` and `strip`.)
