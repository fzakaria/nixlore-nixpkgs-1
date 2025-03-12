From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcevcdec: only enable avx2 when supported in hostPlatform: ffmpeg-full: renable lcevcdec
Date: Wed, 12 Mar 2025 14:30:37 +0000
Message-ID: <379413.rc1991632333@nixpkgs.nixlore.dev>
In-Reply-To: <379413.patch.29ca1c1a789a@nixpkgs.nixlore.dev>
References: <379413@nixpkgs.nixlore.dev> <379413.patch.29ca1c1a789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379413#discussion_r1991632333
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
> @@ -42,16 +42,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        --replace-fail "args.git_version" '"${finalAttrs.version}"' \
> +        --replace-fail "args.git_hash" '"${finalAttrs.src.rev}"' \
> +        --replace-fail "args.git_date" '"1970-01-01"'
> +
> +    ''
> +    + lib.optionalString (!stdenv.hostPlatform.avx2Support) ''
> +      substituteInPlace cmake/modules/Compiler/GNU.cmake \
> +        --replace-fail "-mavx" ""

This smells like it'd disable *any* AVX support, not just AVX2 which mismatches with the guard.
