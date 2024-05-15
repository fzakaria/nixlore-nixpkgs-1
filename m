From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: replace propagated ps input with abspath patch
Date: Wed, 15 May 2024 18:33:37 +0000
Message-ID: <311763.rc1602087510@nixpkgs.nixlore.dev>
In-Reply-To: <311763.rc1602081256@nixpkgs.nixlore.dev>
References: <311763@nixpkgs.nixlore.dev> <311763.rc1602081256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311763#discussion_r1602087510
X-GitHub-Login: rhelmot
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

I was under the impression that this was the kosher way to do this, since direct comparisons are hard to debug if the targeted code changes.
