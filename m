From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: fix building with llvm
Date: Sun, 04 May 2025 16:40:21 +0000
Message-ID: <401862.rc2072659434@nixpkgs.nixlore.dev>
In-Reply-To: <401862.rc2072371885@nixpkgs.nixlore.dev>
References: <401862@nixpkgs.nixlore.dev> <401862.rc2072371885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401862#discussion_r2072659434
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
> @@ -43,7 +43,8 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optional stdenv.hostPlatform.isDarwin utmp;
>  
>    # The test suite seems to have some glibc malloc hooks that don't exist/link on macOS
> -  doCheck = !stdenv.hostPlatform.isDarwin;
> +  # With pkgsLLVM: tests/test-winmsgcond.c:53: assertion 'wmc_end(&wmc, pos + 1, &chg) == pos' failed
> +  doCheck = !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.useLLVM;

It's rather easy to fix the `_GNU_SOURCE`-related errors on darwin, but in the end there's the same `wmc_end(&wmc, pos + 1, &chg) == pos` failure. The failure also occurs on loongarch64-linux, I wonder if it is also the case for other exotic platforms.
