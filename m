From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: disable tests for pkgsStatic
Date: Thu, 02 Nov 2023 21:50:42 +0000
Message-ID: <265093.rc1380818976@nixpkgs.nixlore.dev>
In-Reply-To: <265093.patch.0d3f8871cbfc@nixpkgs.nixlore.dev>
References: <265093@nixpkgs.nixlore.dev> <265093.patch.0d3f8871cbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265093#discussion_r1380818976
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -50,7 +50,8 @@ stdenv.mkDerivation rec {
>    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error=array-bounds";
>    env.NIX_LDFLAGS = lib.optionalString (stdenv.cc.libcxx != null) "-l${stdenv.cc.libcxx.cxxabi.libName}";
>  
> -  doCheck = true;
> +  # Tries to link test binaries binaries dynamically and fails
> +  doCheck = !stdenv.targetPlatform.isStatic;

Are you sure you don't mean hostPlatform?  Target is usually only relevant for compilers.
