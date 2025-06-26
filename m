From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix Windows paths
Date: Thu, 26 Jun 2025 18:29:58 +0000
Message-ID: <418054.rc2169695637@nixpkgs.nixlore.dev>
In-Reply-To: <418054.rc2156101622@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev> <418054.rc2156101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054#discussion_r2169695637
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -107,9 +107,13 @@ stdenv.mkDerivation (
> [...]
> -      + lib.optionalString (doFakeLibgcc) ''
> +      + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
>          ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
>          ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
> +      ''
> +      + lib.optionalString (doFakeLibgcc && stdenv.hostPlatform.isWindows) ''
> +        ln -s $out/bin/libunwind.dll $out/bin/libgcc_s.so
> +        ln -s $out/bin/libunwind.dll $out/bin/libgcc_s.so.1

For Linux targets, the build process will either create a static library (`.a`) for linking into static binaries, or a shared library (`.so*`) for dynamically linked executables. Both of these traditionally get placed into the same directory (`/lib/`) where the linker can find them.

On Windows, a static library works the same (`.a` library extension while built with gcc/clang or `.lib` when build with MSVC) and lives in the same place (`/lib/`). However, when building a shared library for Windows, two files will be generated instead of one. The shared library itself (`.dll`) and a stub library (`.dll.a` for gcc/clang or `.dll.lib` for MSVC). The stub library is linked into the final executable and allows the final link stage to resolve the symbols that are in the DLL. However, it doesn't include the implementation of those symbols. Instead, at runtime the stubbed executable will load the DLL file and execute the corresponding symbol inside of the DLL file when it is needed. Why this is? I'm not entirely sure. But linkers cannot and will not read from a DLL file to link a dynamic executable in Windows. These two files each end up living in different places, as well. The DLL file will live alongside executables (`/bin/`) while the stub file will live alongside other libraries in `/lib/`.

That is why, in order to know how to properly handle this, we need to know from @RossComputerGuy whether the symlinks he is creating were to address link-time issues or runtime issues. If it's a link time problem, then the solution is to symlink the stub file (because the stub file has hardcoded inside of it the name of the DLL file it will open). If the problem is a runtime issue then the solution will be to symlink the DLL file (again, because whatever stub library is looking to open the target has the name of the target DLL hard-coded to load at runtime).

It is also why a simple, straightforward substitution of variables into the paths for this sort of workaround has not yet been arrived at which can handle both Windows and Unix targets. Windows has an entire additional case to consider that is a moot point in Linux, as linking targets on Linux can be done by pointing directly to the shared library but for whatever reason that can't be (or at least isn't being) done on Windows builds.
