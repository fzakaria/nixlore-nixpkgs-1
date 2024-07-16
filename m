From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 16 Jul 2024 23:38:49 +0000
Message-ID: <307880.rc1680174188@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1676981523@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1676981523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1680174188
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

We want to use the wrapper if possible, *but* unfortunately it is kind of difficult to know when we can use it. I think the `TODO` is about the fact that you can sort of bodge detect GNU binutils using `linker == "gold" || linker == "bfd"` which means there's a wrapper (like on aarch64-darwin and now x86_64-darwin). IIRC there's no wrapper if bintools come from LLVM, so that's a case you'd need to guard against.

I think I never really attempted to improve it since the wrapper is inconsequential for GHC itself and I was dissatisfied with the detectability. I think this mess ought to be cleaned up in a different way, i.e. just symlinking from the wrapper to the unwrapped derivation if an unwrapped bintool is available.
