From: "Freax13" <Freax13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: disable tests when building statically
Date: Wed, 11 Sep 2024 08:09:20 +0000
Message-ID: <341023.rc1753523735@nixpkgs.nixlore.dev>
In-Reply-To: <341023.rc1753437262@nixpkgs.nixlore.dev>
References: <341023@nixpkgs.nixlore.dev> <341023.rc1753437262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341023#discussion_r1753523735
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -109,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Checks are broken on aarch64 darwin
>      # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
>      !stdenv.isDarwin &&
> +    # Checks are broken on x86_64 linux musl
> +    !stdenv.hostPlatform.isMusl &&

> An explanation of the actual problem would be nice.

:+1: 

> Also, if the problem is building a shared library, then this should work fine for non-static musl, right? So the check should probably be `!stdenv.hostPlatform.isStatic`?

Yup, you're right, the tests pass on `pkgsMusl`. I wasn't aware that there's a difference between `pkgsStatic` and `pkgsMusl` on Linux, thanks for pointing that out!
