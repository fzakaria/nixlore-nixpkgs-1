From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix Windows paths
Date: Wed, 25 Jun 2025 18:15:02 +0000
Message-ID: <418054.rc2167327881@nixpkgs.nixlore.dev>
In-Reply-To: <418054.rc2156101622@nixpkgs.nixlore.dev>
References: <418054@nixpkgs.nixlore.dev> <418054.rc2156101622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418054#discussion_r2167327881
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

Any consensus on how to best approach this? In previous PRs various ideas have been tossed around, no better practice proposed, and the manual process eventually was allowed to continue. But if we can come up with a best practice, I'm happy to update this PR to leverage it.
