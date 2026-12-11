From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Fri, 11 Dec 2026 15:32:09 +0000
Message-ID: <592996.rc4889890958@nixpkgs.nixlore.dev>
In-Reply-To: <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev> <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996#discussion_r4889890958
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -187,7 +214,9 @@ stdenv.mkDerivation (finalAttrs: {
>    checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
>    # Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for
>    # musl, so the fuzzcheck-asan and fuzzcheck-ubsan programs cannot be linked.
> -  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
> +  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [
> +    "TSTRNNR_OPTS=~fuzzcheck-%san"
> +  ];

Why this formatting change?
