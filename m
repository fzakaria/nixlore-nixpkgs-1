From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Thu, 27 Mar 2025 23:55:54 +0000
Message-ID: <379996.rc2017734967@nixpkgs.nixlore.dev>
In-Reply-To: <379996.rc1946282329@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev> <379996.rc1946282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#discussion_r2017734967
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -44,9 +44,11 @@ let
>      cd ../runtimes
>    '';
>  
> -  postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin) ''
> +  postInstall = lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows) ''
>      # libcxxabi wants to link to libunwind_shared.so (?).
>      ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so

The script I am thinking of is `pkgs/build-support/setup-hooks/win-dll-link.sh`. I am curious to ask @poweredbypie and @puffnfresh. on this. I am partial to trying to symlink harder, because the alternative is such a portability PITA. However, I also recognize the `.dll.a` really ought to go in a separate output too.
