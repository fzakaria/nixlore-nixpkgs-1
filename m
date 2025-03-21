From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 21 Mar 2025 15:18:13 +0000
Message-ID: <385706.rc2007806752@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc2007284524@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc2007284524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2007806752
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -60,18 +61,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteAll ${./libc-shim.tpl} $out/lib/libc.so
> -  '';
> +  postInstall =
> +    lib.optionalString (!isFullBuild) ''
> +      substituteAll ${./libc-shim.tpl} $out/lib/libc.so
> +    ''
> +    + lib.optionalString (isFullBuild && stdenv.hostPlatform.isLinux) ''
> +      ln $out/lib/crt1.o $out/lib/Scrt1.o

Makes sense — could you note that in a comment so it's clear if it should be changed in future?
