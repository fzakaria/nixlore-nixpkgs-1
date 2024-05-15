From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Wed, 15 May 2024 19:56:59 +0000
Message-ID: <311763.rc1602175652@nixpkgs.nixlore.dev>
In-Reply-To: <311763.rc1602081256@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.rc1602081256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1602175652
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

> isn't not building preferable to failing in mysterious ways down the line?

That can happen either way, if they start using it elsewhere in the file, for example.

> I can also make it unconditional on linux, but this will be another mass rebuild.

Probably best not to if it would bring in a dependency that doesn't get used.
