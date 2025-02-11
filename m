From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix mingw build problem
Date: Tue, 11 Feb 2025 05:36:48 +0000
Message-ID: <379996.rc1950256635@nixpkgs.nixlore.dev>
In-Reply-To: <379996.rc1946282329@nixpkgs.nixlore.dev>
References: <379996@nixpkgs.nixlore.dev> <379996.rc1946282329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379996#discussion_r1950256635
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

> @greg-hellings We already have scripts that are supposed to symlink all DLLs from the lib dir into the bin dir, and also do so recursively --- since you don't just need your own libs in their, but also your (transitive) dependencies.
> 
> If we have symlinks putting stuff in both spots, I rather keep the libs in the `lib` dir because it is less strain on rest of Nixpkgs by avoiding a special case for Windows --- libraries are always found in `lib`, on all platforms, and DLLs are only additionally symlinked to `bin` for sake of the windows loader.

Those scripts will symlink dependent libraries into the resulting target library. But those DLL files are still stored in the `bin` directory. For instance, here is the result of building the zlib library on the mingwW64 target:

```
@ ll result/bin/
total 148
lrwxrwxrwx 2 root root      9 Dec 31  1969 libz.dll -> zlib1.dll
-r-xr-xr-x 2 root root 143872 Dec 31  1969 zlib1.dll
```

The zlib1.dll file lives in the `bin` directory. Meanwhile, the `.dll.a` file lives in the `lib` directory:

```
@ ll result/lib/
total 56
-r--r--r-- 2 root root 55490 Dec 31  1969 libz.dll.a
```

Libunwind currently follows the same behavior as other MinGW packages correctly follow. The problem is that there is this symbolic link within the `lib` folder to a target because a downstream library references `libunwind` as `libunwind_shared`. So this link is only to expose the shared link target by a second name. Thus this linking of the `.dll.a` file to `libunwind_shared.dll.a -> libunwind.dll.a` within the same folder.
