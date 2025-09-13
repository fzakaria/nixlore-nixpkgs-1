From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Sat, 13 Sep 2025 16:21:09 +0000
Message-ID: <329995.rc2346816488@nixpkgs.nixlore.dev>
In-Reply-To: <329995.rc2346498721@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev> <329995.rc2346498721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#discussion_r2346816488
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -67,7 +91,12 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--enable-only64bit";
>  
> -  doCheck = true;
> +  # Some tests fail on aarch64 and x86_64 under LLVM.

I remember some tests just breaking entirely. I tried looking on Bugzilla but I don't see anything reported for it. I'm trying to build things right now to rediscover what I did.
