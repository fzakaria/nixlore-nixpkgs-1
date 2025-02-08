From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Sat, 08 Feb 2025 21:17:11 +0000
Message-ID: <379996.rc1947950111@nixpkgs.nixlore.dev>
In-Reply-To: <379996.rc1946282329@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev> <379996.rc1946282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#discussion_r1947950111
X-GitHub-Login: greg-hellings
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

Judging from the comment in the code, as well, I'm going out on a limb and saying this should properly be the stub file that is linked instead of the full shared library. Its libcxxabi that specifically wants a different name for the file at link time.
