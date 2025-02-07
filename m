From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Fri, 07 Feb 2025 12:58:19 +0000
Message-ID: <379996.rc1946488960@nixpkgs.nixlore.dev>
In-Reply-To: <379996.rc1946282329@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev> <379996.rc1946282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#discussion_r1946488960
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

We would also need to be able to differentiate the directory. Windows stores the shared library file under `bin` instead of `lib`. If we can dynamically grab that value as well, then yes. 

I don't strictly know if this linkage is even necessary on Windows.
