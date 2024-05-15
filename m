From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Wed, 15 May 2024 18:37:12 +0000
Message-ID: <311763.rc1602092476@nixpkgs.nixlore.dev>
In-Reply-To: <311763.rc1602081256@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.rc1602081256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1602092476
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -66,7 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ lib.optional stdenv.isDarwin ./006-darwin-always-set-runtime-c-flag.diff;
> +  ++ lib.optional stdenv.isDarwin ./006-darwin-always-set-runtime-c-flag.diff
> +  # On platforms where ps is not part of stdenv, patch the invocation of ps to use an absolute path.
> +  ++ lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) (
> +    substituteAll {
> +      src = ./007-darwin-bsd-ps-abspath.diff;
> +      ps = "${lib.getBin ps}/bin/ps";
> +    });

Since the patch is conditional, doing it this way means that it's quite likely that Linux users will update the package, without realising that the patch no longer applies, meaning the package ends up not even building on FreeBSD and Darwin.

(OfBorg won't help here, because CMake updates have to go to staging, and OfBorg is generally useless on staging because it can never get past building LLVM without timing out.)
