From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix Windows paths
Date: Sun, 22 Jun 2025 00:28:15 +0000
Message-ID: <418054.rc2160187936@nixpkgs.nixlore.dev>
In-Reply-To: <418054.rc2156101622@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev> <418054.rc2156101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054#discussion_r2160187936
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

@alyssais Both `sharedLibDir` and `staticLibDir` make lots of sense, but that still doesn't get away from Windows needing a third type of extension definition for these stub libraries. So it could take care of the directory portion of the logic, but Windows still feels the need to be a special exception.
