From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix Windows paths
Date: Mon, 30 Jun 2025 00:09:19 +0000
Message-ID: <418054.rc2174013633@nixpkgs.nixlore.dev>
In-Reply-To: <418054.rc2156101622@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev> <418054.rc2156101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054#discussion_r2174013633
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

So are you foreseeing that those would be functions that would return `lib/$library.dll.a` and `bin/$library.dll` on Windows but would both return `$prefix/lib/$library.so` on other targets? So they'd be invoked as `stdenv.hostPlatform.extensions.sharedLibraryLink "libfoo"` or similar? If so it would result in duplicated code on non-Windows targets. Not terrible if the command is `ln` but sometimes it's a `mv` or `rm` command. `rm` can be told to ignore failures with `-f` but I don't know if `mv` can be similarly invoked.
