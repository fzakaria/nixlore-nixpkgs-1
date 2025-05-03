From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: fix building with llvm
Date: Sat, 03 May 2025 10:55:12 +0000
Message-ID: <401862.rc2072371885@nixpkgs.nixlore.dev>
In-Reply-To: <401862.patch.f2e5f0a559b9@nixpkgs.nixlore.dev>
References: <401862@nixpkgs.nixlore.dev> <401862.patch.f2e5f0a559b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401862#discussion_r2072371885
X-GitHub-Login: Aleksanaa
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

I guess we just need `!stdenv.hostPlatform.useLLVM` now?
