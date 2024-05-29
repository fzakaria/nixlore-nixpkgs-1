From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 02:17:05 +0000
Message-ID: <315251.rc1618087260@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618063510@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618063510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618087260
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -49,9 +49,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Tries to link test binaries binaries dynamically and fails
> +  # static: Tries to link test binaries binaries dynamically and fails
> +  # llvm: Tries linking with an undefined symbol and fails.
>    doCheck = !stdenv.hostPlatform.isStatic;
>  
> +  checkFlags = lib.optional (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "LDFLAGS=-lc++";
> +

this looks like it could be the PR that does the fix: https://github.com/jemalloc/jemalloc/pull/2348
https://github.com/jemalloc/jemalloc/commit/4422f88d17404944a312825a1aec96cd9dc6c165
