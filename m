From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Sat, 08 Feb 2025 21:10:50 +0000
Message-ID: <379996.rc1947949158@nixpkgs.nixlore.dev>
In-Reply-To: <379996.rc1946282329@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev> <379996.rc1946282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#discussion_r1947949158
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

On Windows the DLL file belongs in the bin directory, where it is. It is the default library search path for dynamic libraries in Windows. For Mingw targets the `.dll.a` file lives in lib, and is used by the linker at build time to reference the external symbols in the DLL file. Unlinke Linux targets, the linkers wont read from the shared library directly, thus the stub library. So for Windows and Linix builds the files are all in the correct locations.

This symbolic link seems only to provide a separate name for the `.so` file as a result of building both shared and static builds together. If we need a parallel in Windows, it probably is the `.dll.a` file that would need this symlinking, not the full DLL file.

But without knowing what the exact down-tree need is for this line, I don't know what the proper solution would be. My guess is this should point to the shared library stub file instead of the full shared lib. But unless I can test that, I can't say for sure.
