From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix Windows paths
Date: Sat, 28 Jun 2025 08:57:56 +0000
Message-ID: <418054.rc2173179206@nixpkgs.nixlore.dev>
In-Reply-To: <418054.rc2156101622@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev> <418054.rc2156101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054#discussion_r2173179206
X-GitHub-Login: alyssais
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

> That is why, in order to know how to properly handle this, we need to know from @RossComputerGuy whether the symlinks he is creating were to address link-time issues or runtime issues.

It was a build failure of Rust libraries, so I think it would be link time.

> It is also why a simple, straightforward substitution of variables into the paths for this sort of workaround has not yet been arrived at which can handle both Windows and Unix targets. Windows has an entire additional case to consider that is a moot point in Linux, as linking targets on Linux can be done by pointing directly to the shared library but for whatever reason that can't be (or at least isn't being) done on Windows builds.

So that sounds to me like the right thing to do might be to have `stdenv.hostPlatform.extensions.sharedLibraryLink` and `stdenv.hostPlatform.extensions.sharedLibraryRuntime`, which are the same on Linux but different on Windows, and then deprecate `stdenv.hostPlatform.extensions.sharedLibrary`?
