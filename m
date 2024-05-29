From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 02:16:26 +0000
Message-ID: <315251.rc1618086929@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618063510@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618063510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618086929
X-GitHub-Login: RossComputerGuy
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

> so i guess either find the change that introduces the fix and patch or add `LDFLAGS` to configureFlags conditionally with a note that it can be removed on update.

This is probably the better and easier solution. I'll add the note to remove it on the next release.

> with `LDFLAGS` added to `configureFlags` it will not be required for `checkFlags`.

Alright, I'll remove the `checkFlags`.
