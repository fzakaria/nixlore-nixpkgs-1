From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 21:42:14 +0000
Message-ID: <335593.rc1721067417@nixpkgs.nixlore.dev>
In-Reply-To: <335593.rc1721051432@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev> <335593.rc1721051432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#discussion_r1721067417
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1121,7 +1121,11 @@ substituteAllInPlace() {
> [...]
>      if [ "${noDumpEnvVars:-0}" != 1 ]; then
> -        install -m 0600 <(export 2>/dev/null) "$NIX_BUILD_TOP/env-vars" || true
> +        # On darwin, install(1) cannot be called with /dev/stdin or fd from process substitution
> +        # so first we create the file and then write to it
> +        # See https://github.com/NixOS/nixpkgs/issues/335016
> +        install -m 0600 /dev/null "$NIX_BUILD_TOP/env-vars" || true
> +        export 2>/dev/null >| "$NIX_BUILD_TOP/env-vars" || true
>      fi

Thanks, yeah that was indeed why I attempted to do it in one pass initially.
